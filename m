From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Tue, 10 May 2022 07:29:00 +0000
Message-ID: <140898.r967299126@nixpkgs.nixlore.dev>
In-Reply-To: <140898@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#pullrequestreview-967299126
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this PR! I successfully ran my Nextcloud instance in `/nextcloud`, and can confirm that it works in general. I did not test another application in a separate webroot, like @beardhatcode suggested, so we should probably do that.

Further, it is really hard to see the changes to the nginx configuration (`location` setting). Did you change anything there apart from setting `root`? There is a sample configuration here: https://docs.nextcloud.com/server/latest/admin_manual/installation/nginx.html?highlight=nginx#nextcloud-in-a-subdir-of-the-nginx-webroot, but it is also not very clear what the difference to the `/` webroot configuration options are.

Finally, when setting `overwriteWebroot` to a value without an initial slash (e.g., `nextcloud`), I get a weird error `mkdir: missing operand`. Should we perform some sanity checks on this configuration option such as checking for an initial slash? (Or at least point at the slash in the documentation?)
