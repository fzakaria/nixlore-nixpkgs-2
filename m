From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-cluster: 0.14.4 -> 0.14.5
Date: Sat, 26 Feb 2022 22:18:24 +0000
Message-ID: <160460.rc815360018@nixpkgs.nixlore.dev>
In-Reply-To: <160460.rc815356979@nixpkgs.nixlore.dev>
References: <160460@nixpkgs.nixlore.dev> <160460.rc815356979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160460#discussion_r815360018
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs-cluster/default.nix b/pkgs/applications/networking/ipfs-cluster/default.nix
> @@ -2,17 +2,24 @@
> [...]
>    };
>  
> +  # Disable flaky test until https://github.com/ipfs/ipfs-cluster/issues/1586 is fixed
> +  postPatch = ''
> +    substituteInPlace 'monitor/metrics/window_test.go' --replace \
> +      'func TestWindow_Distribution(t *testing.T) {' \
> +      'func TestWindow_Distribution(t *testing.T) { t.Skip("Skipping flaky test")'
> +  '';

I'm inclined to not delete the entire file as there are quite a few other tests in there that don't fail.
