From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udp2raw: init at 20200818.0
Date: Tue, 29 Nov 2022 18:38:03 +0000
Message-ID: <203424.rc1035134723@nixpkgs.nixlore.dev>
In-Reply-To: <203424.patch.54108e13e72e@nixpkgs.nixlore.dev>
References: <203424@nixpkgs.nixlore.dev> <203424.patch.54108e13e72e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203424#discussion_r1035134723
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/udp2raw/default.nix b/pkgs/tools/networking/udp2raw/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/wangyu-/udp2raw";
> +    description = "A tunnel which turns UDP traffic into encrypted UDP/FakeTCP/ICMP traffic by using a raw socket";
> +    license = lib.licenses.mit;
> +    changelog = "https://github.com/wangyu-/udp2raw/releases/tag/${version}";
> +    maintainers = with lib.maintainers; [ chvp ];
> +    platforms = lib.platforms.linux;

```suggestion
  meta = with lib; {
    homepage = "https://github.com/wangyu-/udp2raw";
    description = "A tunnel which turns UDP traffic into encrypted UDP/FakeTCP/ICMP traffic by using a raw socket";
    license = licenses.mit;
    changelog = "https://github.com/wangyu-/udp2raw/releases/tag/${version}";
    maintainers = with maintainers; [ chvp ];
    platforms = platforms.linux;
```
