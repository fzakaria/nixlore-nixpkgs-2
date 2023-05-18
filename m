From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.11.1 -> 1.12.4
Date: Thu, 18 May 2023 00:32:49 +0000
Message-ID: <232340.c1552250128@nixpkgs.nixlore.dev>
In-Reply-To: <232340@nixpkgs.nixlore.dev>
References: <232340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232340#issuecomment-1552250128
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @\\ofborg build mumble @\\ofborg build pothos
>
> Appear broken by this, nixos x86_64.

Odd; I can reproduce on non-NixOS Linux. Here's the `tail` of the build logs of `mumble` and `pathos`, ~~it looks like the library headers aren't being added to the Store~~.

(Edit: Turns out, `mumble` and `pathos` behave oddly with multi-output derivations.)

Build logs

## `mumble`
```
CMake Error in src/mumble/CMakeLists.txt:
  Imported target "Poco::XML" includes non-existent path

    "/nix/store/7qrk9wmdfmm129p9y4fydr70rd59bmpk-poco-1.12.4/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in src/mumble/CMakeLists.txt:
  Imported target "Poco::XML" includes non-existent path

    "/nix/store/7qrk9wmdfmm129p9y4fydr70rd59bmpk-poco-1.12.4/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```
## `pathos`
```
CMake Error in lib/CMakeLists.txt:
  Imported target "Poco::Foundation" includes non-existent path

    "/nix/store/7qrk9wmdfmm129p9y4fydr70rd59bmpk-poco-1.12.4/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.

```
Result of `ls /nix/store/7qrk9wmdfmm129p9y4fydr70rd59bmpk-poco-1.12.4`
```sh
$ ls /nix/store/7qrk9wmdfmm129p9y4fydr70rd59bmpk-poco-1.12.4
bin  lib
```
