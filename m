From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Mon, 31 Aug 2020 21:02:39 +0000
Message-ID: <94917.r478952738@nixpkgs.nixlore.dev>
In-Reply-To: <94917@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#pullrequestreview-478952738
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your work on this module. I tested this on my infra and did not faced any issue so far. The systemd service is nicely hardened, kudos!

The`types.attrs`-based configuration seems a bit loose to me. Having to deploy the whole configuration just to read you're missing a mandatory attribute in the service logs is a long and tedious process. I think we should leverage either the NixOS module system either the software itself to validate as much configuration as possible at build time.

It seems like biboumi lacks such a `-t` config test flag. It's a shame. I opened a PR upstream adding this: https://lab.louiz.org/louiz/biboumi/-/merge_requests/56. I think we can move forward with this PR without this static test though.

In the meantime, we probably could add either add some module options/assertions for the mandatory attributes (hostname, password).

Once that being done, I think we'll be ready to merge this.
