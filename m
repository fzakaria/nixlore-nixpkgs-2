From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `attrArgName`
Date: Wed, 15 Jun 2022 12:13:27 +0000
Message-ID: <177576.c1156394683@nixpkgs.nixlore.dev>
In-Reply-To: <177576@nixpkgs.nixlore.dev>
References: <177576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177576#issuecomment-1156394683
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that a duplicate definition error occurs is an implementation detail, so it shouldn't have a user-facing fix.

I think I framed this solution wrong. The root of the problem is that it's currently impossible to differentiate the `name` arguments that are set at two different levels when `type = moduleType` or `type = (extendModules f).type`.
Modules defined in such options are merged with their parent module, causing a _correct_ message about the duplicate `name` argument.

This PR isn't so much about solving the error message, as it is about being able to differentiate those names and use both their values in the resulting nested submodules.

> However, the capability of being able to specify the attribute name for "name" seems useful in itself.
> In fact, this is very similar to this PR and relates to that discussion: [#97378 (comment)](https://github.com/NixOS/nixpkgs/pull/97378#issuecomment-832355903)

I agree. Renaming or qualifying the `name` always felt like fighting the module system, while using multiple names is a perfectly valid thing to do.

I did think about your `nameStack` solution when I encountered the problem, and I saw the following challenges:

 - The `nameStack` value would have to correspond to the innermost set of modules in case of `extendModules`/`moduleType`. Otherwise, some names will be lost. This can not be achieved with a regular type, unless we use some sort of counter to set priorities. A special `specialArgs` might be an easier solution, but no less ugly imo.
 - Having a `extendModules` always cause the `nameStack` parameter to be overridden breaks the unwritten rule that an option with `type = moduleType` and no definitions is a clone of its parent module (modulo `prefix`).
 - Reconstructing the names from `nameStack` is finicky, having to track the order in which names were set, and through which options, so the correct number of pops can be determined.
