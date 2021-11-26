From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libresolv: fix build on aarch64-darwin
Date: Fri, 26 Nov 2021 13:42:21 +0000
Message-ID: <147453.rc757505577@nixpkgs.nixlore.dev>
In-Reply-To: <147453.rc757294794@nixpkgs.nixlore.dev>
References: <147453@nixpkgs.nixlore.dev> <147453.rc757294794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147453#discussion_r757505577
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -238,7 +238,7 @@ let
>  
>  in
>  
> -developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
> +developerToolsPackages_11_3_1 // macosPackages_11_0_1 // rec {

Okay. I can update it to call `applePackage` like the other derivations. It shouldn’t use `pkgs.darwin.configd` because that will get replaced by the SDK package on `aarch64-darwin`, which is the problem that’s being worked around. Should I add a comment explaining why it’s not following the pattern of the other headers-only variants?

Also, would it be better to default `Security` to `null` in the call or pass it in even though it’s not going to be used in the headers-only derivation?
