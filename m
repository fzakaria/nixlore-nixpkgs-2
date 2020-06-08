From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-apcupsd-exporter: unstable-2019-03-14 -> 0.2.0
Date: Mon, 08 Jun 2020 14:18:38 +0000
Message-ID: <89809.rc436745308@nixpkgs.nixlore.dev>
In-Reply-To: <89809.rc436741214@nixpkgs.nixlore.dev>
References: <89809@nixpkgs.nixlore.dev> <89809.rc436741214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89809#discussion_r436745308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/apcupsd-exporter.nix b/pkgs/servers/monitoring/prometheus/apcupsd-exporter.nix
> @@ -1,27 +1,23 @@
> [...]
> +  vendorSha256 = "09x8y8pmgfn897hvnk122ry460y12b8a7y5fafri5wn9vxab9r82";
>  
>    meta = with stdenv.lib; {
>      description = "Provides a Prometheus exporter for the apcupsd Network Information Server (NIS)";
>      homepage = "https://github.com/mdlayher/apcupsd_exporter";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ maintainers."1000101" ];
> +    maintainers = with maintainers; [ "1000101" mdlayher ];

```
nix-repl> builtins.toJSON (with stdenv.lib; with maintainers;  [ maintainers."1000101" mdlayher ])
"[{\"email\":\"b1000101@pm.me\",\"github\":\"1000101\",\"githubId\":791309,\"name\":\"Jan Hrnko\"},{\"email\":\"mdlayher@gmail.com\",\"github\":\"mdlayher\",\"githubId\":1926905,\"name\":\"Matt Layher\"}]"

nix-repl> builtins.toJSON (with stdenv.lib; with maintainers;  [ "1000101" mdlayher ])
"[\"1000101\",{\"email\":\"mdlayher@gmail.com\",\"github\":\"mdlayher\",\"githubId\":1926905,\"name\":\"Matt Layher\"}]"
```
