From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ec2-metadata-fetcher: use IMDSv2, fetch public-ipv4 as well
Date: Fri, 16 Oct 2020 19:44:35 +0000
Message-ID: <96593.c710503870@nixpkgs.nixlore.dev>
In-Reply-To: <96593@nixpkgs.nixlore.dev>
References: <96593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96593#issuecomment-710503870
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found it completely impossible to test the openstack side of this: I can't find a provider that will give me openstack access at an affordable price, asking in `#nixos` or the PR-in-distress thread never found someone who had the resources to help, and the openstack "devstack" script never gave me a working stack to test with. On this front, I really feel that I've done my due diligence, and that nobody seems to be using this feature anyway.

I have done the next best thing I could think of: I built EC2 images with `useImdsToken = false` to generate the IMDS fetcher script as it will run when baked into an openstack image, and made sure that the metadata fetcher script continues to work. The IMDS version the script uses is explicitly documented as compatible in the openstack docs.

I am curious to see what will happen if this script runs on an EC2 instance with no public IPv4 address (i.e., isolated VPC), but my AWS-fu is not good enough to set that up yet.
