From: "marmolak" <marmolak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Tue, 14 Nov 2023 09:45:43 +0000
Message-ID: <116473.c1809869581@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-1809869581
X-GitHub-Login: marmolak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I admit that it's quick hack which just work for me and it's not generic solution.

If I take a look at my octoprint installation:
```
# ls -lad /var/lib/octoprint-root/
drwxrwx--- 3 octoprint octoprint 4096 Nov  3 19:52 /var/lib/octoprint-root/

# ls -la /var/lib/octoprint-root/
...
drwxrwx--- 14 octoprint octoprint 4096 Nov 14 10:40 octoprint
```

and octoprint is happy and allows me to load configuration from backup.

If I take a look at octoprint process:
```
/nix/store/nmrj4aidbirh933jg8yisn54dq6633l3-python3-3.10.13/bin/python3.10 /nix/store/ig4yzw85w1v053xjpj9ysyqdib0rpypw-python3.10-OctoPrint-1.8.7/bin/.octoprint-wrapped serve -b /var/lib/octoprint-root/octoprint
```
and -b param mean:
```
-b, --basedir PATH  Specify the basedir to use for configs, uploads,
                      timelapses etc.
```


Or maybe I don't understand your question. :/
