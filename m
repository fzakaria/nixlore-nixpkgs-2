From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: 0.0.16 -> 0.0.17
Date: Wed, 21 Jul 2021 09:05:35 +0000
Message-ID: <123257.rc673796455@nixpkgs.nixlore.dev>
In-Reply-To: <123257.rc663415918@nixpkgs.nixlore.dev>
References: <123257@nixpkgs.nixlore.dev> <123257.rc663415918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123257#discussion_r673796455
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/0004-Fix-test-propgated-PYTHONPATH-in-Popen.patch b/pkgs/applications/window-managers/qtile/0004-Fix-test-propgated-PYTHONPATH-in-Popen.patch
> @@ -0,0 +1,39 @@
> [...]
> +             raise RuntimeError("not here yet")
> +@@ -384,10 +384,12 @@
> + 
> +         def spawn():
> +             nonlocal proc
> +-            proc = subprocess.Popen(args, env={"DISPLAY": self.display})
> ++            pythonpath=os.environ["PYTHONPATH"]
> ++            print("lol pythonpath : {pythonpath}")

This was just for debugging, I forgot to remove this line. But you're right I forgot the f-string XD.
