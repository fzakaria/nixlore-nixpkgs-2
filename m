From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: influxdb service (collectd) broken due to unsupported xen versions
Date: Wed, 02 Feb 2022 20:45:43 +0000
Message-ID: <157543.c1028342615@nixpkgs.nixlore.dev>
In-Reply-To: <157543@nixpkgs.nixlore.dev>
References: <157543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157543#issuecomment-1028342615
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit the same problem, I now override collectd in my overlay like this:

`collectd = super.collectd.override { xen = null; };`

The arguments also get passed to all collectd plugins so this is effective.
