From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: add support for powershellgallery.com OData API (#190202)
Date: Thu, 15 Sep 2022 22:15:20 +0000
Message-ID: <190219.c1248690214@nixpkgs.nixlore.dev>
In-Reply-To: <190219@nixpkgs.nixlore.dev>
References: <190219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190219#issuecomment-1248690214
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also disagree with disabling `set -e`/`set -u`. I get that the issues those report are inconsistent, but having any error checking as opposed to none is a huge postitive in my opinion. The problems that occur because of these flags are both minimal and easily circumvented, and the added benefits are a big positive.

The article linked for `set -u` especially does not make much sense to me. `$i` -> `${i-}` is something that can break compatibility with scripts that do not abide by it, but with a small and controlled scope such as `nuget-to-nix` this really is not something that influences us. While I do agree that it would be a lot nicer if all errors were catched at once, that does not invalidate the usefulness of catching them one-by-one.
