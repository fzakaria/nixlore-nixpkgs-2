From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: cloud connection issues
Date: Sun, 20 Jun 2021 20:47:30 +0000
Message-ID: <127375.c864609903@nixpkgs.nixlore.dev>
In-Reply-To: <127375@nixpkgs.nixlore.dev>
References: <127375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127375#issuecomment-864609903
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- claim patch: I think you don't patch the path to netdatacli? Of course as long as it's not working it doesn't really matter :)
- pem permissions: no, I had to that manually. I think it's because I ran it as root and it couldn't detect the correct user because `get_config_value` has the wrong paths etc
- journald: Odd - I used pkgs.override to get the unstable netdata pkg into 21.05 and the module definition is the same as on master so I don't understand where the syslog config comes from. For me this returns

  ```
	# debug log = /var/log/netdata/debug.log
	# error log = /var/log/netdata/error.log
	# access log = /var/log/netdata/access.log
  ```

  Do you have an override somewhere?

Thanks for your PRs!
