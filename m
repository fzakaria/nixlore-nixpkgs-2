From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: add support for x86_64-darwin
Date: Fri, 27 Nov 2020 01:36:16 +0000
Message-ID: <101262.rc531313344@nixpkgs.nixlore.dev>
In-Reply-To: <101262.patch.f4ed4a324d09@nixpkgs.nixlore.dev>
References: <101262@nixpkgs.nixlore.dev> <101262.patch.f4ed4a324d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101262#discussion_r531313344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -1,29 +1,46 @@
> [...]
> +  else
> +    fetchurl {
> +      url = "${base_url}/${version}/ubuntu_64bit/session-manager-plugin.deb";
> +      sha256 = "0z59irrpwhjjhn379454xyraqs590hij2n6n6k25w5hh8ak7imfl";
> +    };
>  
> -  nativeBuildInputs = [ autoPatchelfHook dpkg ];
> +  nativeBuildInputs = [ ] ++ stdenv.lib.optionals stdenv.hostPlatform.isLinux [

```suggestion
  nativeBuildInputs = stdenv.lib.optionals stdenv.hostPlatform.isLinux [
```
