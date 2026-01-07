From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 07 Jan 2026 20:02:21 +0000
Message-ID: <230623.c3720563534@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-3720563534
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As promised:

- The package and it's documentation can be found [here](https://github.com/TheRealGramdalf/nixos/tree/main/pkgs/wazuh)
- The module can be found [here](https://github.com/TheRealGramdalf/nixos/tree/main/mods/nixos/wazuh)

I don't believe the module quite works at the moment, the next step is to figure out how to best deal with `/var/ossec`. There should be some notes in the package documentation pointing to how the docker image does things - the docker image is very similar to how NixOS deployment works (in terms of technical challenges), so it may even be possible to use most  of the scripts used to e.g. set file permissions and set up bind mounts with some slight modifications. 

For things that would help speed up development, here's a couple starters:
- If someone were to document each of the folders from a typical `/var/ossec` setup (a diagram based on `tree /var/ossec` would be great) that would help.
  - Primarily I'm interested in what the folder is used by (server vs agent), what the permissions are (can be found in a script in the docker image I believe), and when the files change (at build time only, build time and run time, or only at runtime) 
- The other factor that slows down development is compiling the package -  I have a relatively powerful machine, but I'm running into OOM states more than I'd like - possibly due to the lack of swap and my filesystem of choice being ZFS.
  - ZRAM doesn't seem to help much, and I suspect it may even hurt in an OOM state if data gets compressed by ZFS and then further by ZRAM. If anyone happens to have any pointers on what settings I could try to prevent that from happening it could reduce the number of failed builds.
  - I do have a server capable of remote builds, but due to an older CPU it ends up compiling much slower unless parallel builds are enabled
  - I was hoping to upgrade my dev machine to 32GB from 16GB, but due to the rise in price of DDR5 SODIMM that isn't an option at the moment.


Apologies for the somewhat off-topic notes about RAM, but it affects how fast I can iterate on a build so I figured it was worth asking
