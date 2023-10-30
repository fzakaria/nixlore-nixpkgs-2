From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/microsoft-edge: Reuse chromium tests to add tests for microsoft-edge
Date: Mon, 30 Oct 2023 15:46:03 +0000
Message-ID: <257165.rc1376440168@nixpkgs.nixlore.dev>
In-Reply-To: <257165.patch.0e9c366147ce@nixpkgs.nixlore.dev>
References: <257165@nixpkgs.nixlore.dev> <257165.patch.0e9c366147ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257165#discussion_r1376440168
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
> @@ -152,7 +152,7 @@ mapAttrs (channel: chromiumPkg: makeTest {
>      @contextmanager
>      def test_new_win(description, url, window_name):
>          create_new_win()
> -        machine.wait_for_window("New Tab")
> +        machine.wait_for_window("New (:?t|T)ab")

```suggestion
        machine.wait_for_window("New [tT]ab")
```
