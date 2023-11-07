From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 10:57:37 +0000
Message-ID: <160346.rc1384740900@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc1384546002@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc1384546002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1384740900
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -0,0 +1,37 @@
> [...]
> +## buildCustomComponent
> +
> +Custom components should be packaged using the `buildCustomComponent`
> +function, that is provided by `home-assistant`. It builds upon
> +`buildPythonPackage` but uses a custom install and check phase.
> +
> +Python runtime dependencies that the component requires go into
> +`propagatedBuildInputs`.

ah right, because you're using `python.pkgs.callPackage` for the in-tree custom components (https://github.com/NixOS/nixpkgs/pull/160346/files#diff-843aa716f56e9c6c540c99c5461a90a32efd9422be9a251dcf67244a4b8d6421R570).

Looks like for an out-of-tree custom component I can take `home-assistant.python` to get the 'right' python :+1:
