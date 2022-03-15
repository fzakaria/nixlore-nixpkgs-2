From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: init at 0.0.10
Date: Tue, 15 Mar 2022 05:13:37 +0000
Message-ID: <162984.rc826587478@nixpkgs.nixlore.dev>
In-Reply-To: <162984.rc825496160@nixpkgs.nixlore.dev>
References: <162984@nixpkgs.nixlore.dev> <162984.rc825496160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162984#discussion_r826587478
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  cargoSha256 = "BwB3KgmI5XnZ5uHv6f+kGKBzpyxPWcoKvF7qw90eorI=";
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    python3Full
> +    perl
> +    autoPatchelfHook

```nix
  preFixup = ''
    patchelf --add-needed ${vulkan-loader}/lib/libvulkan.so.1 $out/bin/lapce
  '';
```

removed autoPatchelfHook
