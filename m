From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Mon, 08 Aug 2022 12:45:50 +0000
Message-ID: <185234.c1208081317@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1208081317
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure if that's the right thing to do, because right now we have that merging is `definitions -> value`. By simply renaming, it becomes `values -> value`, which is inaccurate. A possible solution to this ambiguity is to qualify "value" where relevant. E.g. merging is `config values -> option value`.

Here's a start for a new vocabulary, including relevant preexisting definitions.

New definitions (as in defining the terminology):

* **config value**: values that can occur in the config section, usually excluding the option path (submodules blur this line). Config values can be any of _config value wrapper or any value that conforms to the (shallow) type `check` function, and they should conform to any further checks imposed by the type `merge` function.
* **option value**: merged values that occur in the module arguments under `options.<option path>.value` and `config.<option path>`, constructed by the option `type.merge` function and optional `apply` function.
* **config value wrapper**: value returned by a _config value modifier_ (TODO: do we have an existing term for this?)
* **config value modifier**: `mkIf`, `mkForce`, etc
* **definition** (possibility 1; we should pick one): ambiguous legacy term; avoid it
* **definition** (possibility 2): a combination of option path and either an option declaration, config value, or option value at that location
* **definition** (possibility 3): an option path + option declaration

Preexisting (or more obvious?) definitions:

* **config section**: the `config` attribute of a module
* **option path**: the attribute path that leads to a `mkOption` expression, as defined in the options section
* **options section**: the `options` attribute of a module

Known flaws:
 - The _`config`_ module argument contains _option_ values, not _config_ values. If you know that the module system never exposes config values to modules, this may be ok, but still awkward use of words.

Alternatives:

Use "config" for all "value-level as opposed to type-level-ish" roles:
 - **config constituent**: _config value_ from "New definitions" above
 - **config value**: _option value_ from "New definitions" above
 - ~**option value**~: return value of `mkOption`. Not really useful, but that's a feature, because config value and option value would be too similar anyway. Avoid.

Any other ideas?
