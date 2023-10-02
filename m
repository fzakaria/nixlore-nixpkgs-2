From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add systemd-tmpfiles exclusion of temporary directories
Date: Mon, 02 Oct 2023 22:15:28 +0000
Message-ID: <257828.r1653596260@nixpkgs.nixlore.dev>
In-Reply-To: <257828@nixpkgs.nixlore.dev>
References: <257828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257828#pullrequestreview-1653596260
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Although I also didn't experience that before, the behavior seems easy to explain looking at our current default systemd-tmpfiles configs.

We have in `/etc/tmpfiles.d/tmp.conf`:
```
# Clear tmp directories separately, to make them easier to override
q /tmp 1777 root root 10d
q /var/tmp 1777 root root 30d
```

Furthermore in `/etc/tmpfiles.d/systemd-tmp.conf` the root tmp directories are explicitly excluded from cleanup with:
```
# Exclude namespace mountpoints created with PrivateTmp=yes
x /tmp/systemd-private-%b-*
X /tmp/systemd-private-%b-*/tmp
x /var/tmp/systemd-private-%b-*
X /var/tmp/systemd-private-%b-*/tmp
```

The PR looks reasonable enough to me.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
