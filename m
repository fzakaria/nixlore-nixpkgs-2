From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS autoexpand doesn't work
Date: Sat, 12 Dec 2020 14:33:28 +0000
Message-ID: <106745.c743764664@nixpkgs.nixlore.dev>
In-Reply-To: <106745@nixpkgs.nixlore.dev>
References: <106745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106745#issuecomment-743764664
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test seems to be specifically covering when autoexpand is disabled: https://github.com/openzfs/zfs/blob/b2255edcc0099e62ad46a3dd9d64537663c6aee3/tests/zfs-tests/tests/functional/cli_root/zpool_expand/zpool_expand_002_pos.ksh#L75-L80


```
	typeset autoexp=$(get_pool_prop autoexpand $TESTPOOL1)

	if [[ $autoexp != "off" ]]; then
		log_fail "zpool $TESTPOOL1 autoexpand should be off but is " \
		    "$autoexp"
	fi
```
