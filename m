From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fresh install - Error: Command "upgrade" is not defined.
Date: Mon, 01 Feb 2021 17:16:20 +0000
Message-ID: <111175.c771014946@nixpkgs.nixlore.dev>
In-Reply-To: <111175@nixpkgs.nixlore.dev>
References: <111175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111175#issuecomment-771014946
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might sense to verify the `installed: true/false` result of `status` after the `maintenance:install` block, before executing `upgrade`, e.g. using `--output=json` and `jq -e '.["installed"]`, where `-e` causes `jq`'s returncode to represent the boolean value of `installed`.

The `--output=json` of `nextcloud-occ` is unclean. Instead of returning simply JSON, it also returns an informative message on the same FD:
```
Nextcloud is not installed - only a limited number of commands are available
{"installed":false,"version":"20.0.5.2","versionstring":"20.0.5","edition":""}
```

Although this should be fixed upstream in the long term (see also https://github.com/nextcloud/server/issues/23596), it needs to be stripped away for now (e.g. using `grep -v ...`).
