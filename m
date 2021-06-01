From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/docker: pass tlsVerify to support http registries
Date: Tue, 01 Jun 2021 12:28:41 +0000
Message-ID: <125211.rc643056090@nixpkgs.nixlore.dev>
In-Reply-To: <125211.patch.ab4649e9d11f@nixpkgs.nixlore.dev>
References: <125211@nixpkgs.nixlore.dev> <125211.patch.ab4649e9d11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125211#discussion_r643056090
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -86,6 +86,8 @@ rec {
>      , finalImageName ? imageName
>        # This used to set a tag to the pulled image
>      , finalImageTag ? "latest"
> +      # This is used to disable skopeo tls fetch

```suggestion
      # This is used to disable TLS certificate verification, allowing access to http registries on (hopefully) trusted networks
```
