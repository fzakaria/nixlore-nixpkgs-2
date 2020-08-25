From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: use pythons logging module
Date: Tue, 25 Aug 2020 08:55:37 +0000
Message-ID: <96254.rc476288714@nixpkgs.nixlore.dev>
In-Reply-To: <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
References: <96254@nixpkgs.nixlore.dev> <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96254#discussion_r476288714
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -88,22 +89,25 @@
> [...]
>  def make_command(args: list) -> str:
>      return " ".join(map(shlex.quote, (map(str, args))))
>  
>  
>  def create_vlan(vlan_nr: str) -> Tuple[str, str, "subprocess.Popen[bytes]", Any]:
> -    global log
> -    log.log("starting VDE switch for network {}".format(vlan_nr))
> +    logger.info("starting VDE switch for network {}".format(vlan_nr))

```suggestion
    logger.info(f"starting VDE switch for network {vlan_nr}"
```
