From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spark: init 3.2.1 and test on aarch64-linux
Date: Thu, 10 Mar 2022 04:53:02 +0000
Message-ID: <160075.c1063663406@nixpkgs.nixlore.dev>
In-Reply-To: <160075@nixpkgs.nixlore.dev>
References: <160075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160075#issuecomment-1063663406
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure the versions of AWS managed services should be a consideration for something that can also be deployed as a self-managed service. 3.1.x is also a stable release, and it is still available in nixpkgs for anyone to use, but having spark/spark3 default to the latest stable release makes more sense.

That's a good point! I updated it so spark3 points to the latest.

> This change would also need an entry in the [release notes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes).

Good catch! I forgot to do this for my hadoop PR... any ideas on the best way to get those changes logged? Since `aarch64` is supported by hadoop and https://github.com/NixOS/nixpkgs/commit/4536186f188745d878f31bc2fcdaabfc085957c4 was merged I can now run spark on my M1 Mac. I know Apple Silicon isn't a high-tier platform, but I think it's still something that would be interesting to have announced.

> The error messages you're seeing on running spark-shell are probably because the `TERM` environment variable is not set correctly. I don't see them on my machine.
> 
> ```
> [illustris@desktop:~]$ nix shell github:ConnorBaker/nixpkgs/spark_3_2_1#spark3_2_1 -c spark-shell
> 22/03/09 00:39:00 WARN Utils: Your hostname, desktop resolves to a loopback address: 127.0.0.2; using 192.168.140.57 instead (on interface enp11s0)
> 22/03/09 00:39:00 WARN Utils: Set SPARK_LOCAL_IP if you need to bind to another address
> Setting default log level to "WARN".
> To adjust logging level use sc.setLogLevel(newLevel). For SparkR, use setLogLevel(newLevel).
> 22/03/09 00:39:04 WARN NativeCodeLoader: Unable to load native-hadoop library for your platform... using builtin-java classes where applicable
> Spark context Web UI available at http://192.168.1.57:4040
> Spark context available as 'sc' (master = local[*], app id = local-1646766544484).
> Spark session available as 'spark'.
> Welcome to
>       ____              __
>      / __/__  ___ _____/ /__
>     _\ \/ _ \/ _ `/ __/  '_/
>    /___/ .__/\_,_/_/ /_/\_\   version 3.2.1
>       /_/
> 
> Using Scala version 2.12.15 (OpenJDK 64-Bit Server VM, Java 1.8.0_272)
> Type in expressions to have them evaluated.
> Type :help for more information.
> 
> scala>
> ```

You're right, I think my shell was funky. I'm unable to reproduce it now. 

> Finally, this isn't a big deal, but could you change the package name from `spark3_2_1` to `spark_3_2_1` for the sake of consistency with hadoop? The `_1` could even be omitted from the name since the last digit is usually incremented for updates that fix bugs and improve stability.

Yep! I changed it so it matches the versioning used for hadoop and took your recommendation to drop the point release from the name.

Thank you so much for the awesome feedback!
