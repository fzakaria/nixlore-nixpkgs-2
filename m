From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreth: init at 0.11.5
Date: Fri, 30 Dec 2022 21:07:08 +0000
Message-ID: <208387.rc1059520071@nixpkgs.nixlore.dev>
In-Reply-To: <208387.patch.7bfbdc5fdaaf@nixpkgs.nixlore.dev>
References: <208387@nixpkgs.nixlore.dev> <208387.patch.7bfbdc5fdaaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208387#discussion_r1059520071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/coreth/default.nix b/pkgs/applications/networking/coreth/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postInstall = "mv $out/bin/{plugin,evm}";
> +
> +  meta = with lib; {
> +    description = "Code and wrapper to extract Ethereum blockchain functionalities without network/consensus, for building custom blockchain services";
> +    homepage = "https://github.com/ava-labs/coreth";
> +    changelog = "https://github.com/ava-labs/coreth/releases/tag/v${version}";
> +    license = licenses.lgpl3Only;
> +    maintainers = with maintainers; [ urandom ];

```suggestion
    maintainers = with maintainers; [ urandom ];
    # In file included from ../go/pkg/mod/github.com/zondax/hid@v0.9.1-0.20220302062450-5552068d2266/hid_enabled.go:38:
    # ./hidapi/mac/hid.c:693:34: error: use of undeclared identifier 'kIOMainPortDefault'
    #     entry = IORegistryEntryFromPath(kIOMainPortDefault, path);
    broken = stdenv.isDarwin;
```
