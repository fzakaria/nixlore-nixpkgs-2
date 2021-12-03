From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix and add module
Date: Fri, 03 Dec 2021 22:39:34 +0000
Message-ID: <147714.c985889827@nixpkgs.nixlore.dev>
In-Reply-To: <147714@nixpkgs.nixlore.dev>
References: <147714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147714#issuecomment-985889827
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, there is another thing which would be nice to add. Could you add an option `secretKeyFile` which requires the user to either specify a path to a file that contains the secret key (and inject a line to read the file in the config), or `null` if they intend to specify `SECRET_KEY` manually themselves.

This is important because if a `SECRET_KEY` is not specified, powerdns-admin will still start but with [the default key](https://github.com/ngoduykhanh/PowerDNS-Admin/blob/701a442d126ebd816d2a9728dba5d3a306ba0efb/powerdnsadmin/default_config.py) which allows anyone to trivially spoof a session. The README didn't even mention this [until someone sent a PR](https://github.com/ngoduykhanh/PowerDNS-Admin/pull/931) earlier this year. We need to make this explicit so users can't accidentally spin up an insecure instance.
