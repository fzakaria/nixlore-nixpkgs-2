From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] create-amis.sh: configure from env and work with ZFS AMIs
Date: Wed, 15 Sep 2021 00:35:56 +0000
Message-ID: <137929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137929
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The existing script has several hardcoded values that can now be overriden from the environment to make it a bit more flexible. In addition, some logic has been added to make the multi-image output of the ZFS AMI added in #106574 work properly.

It is also now possible to upload AMIs as private by setting the `PRIVATE` variable in the env.

I am assuming we use this script somewhere in the CI chain so I tried to make the changes in such a way that it wouldn't break it's original API.

The ZFS AMIs uploaded with this script have been tested and are working.

###### Things done
Built custom ZFS AMIs based on a work configuration and uploaded them successfully to a private s3 bucket using this script. Those AMIs were also successfully accessed with the bootstrap AWS key as well as keys specified in the NixOS config.

Also have now used said AMIs in a production environment as a base for [bitte](https://github.com/input-output-hk/bitte) client nodes.

### Testing Images:
To assist with review, here are a few public AMIs built with the latest force push at time of writing:
```nix
  {
    eu-central-1 = "ami-07cf06fc2cf0de485";
    us-east-2 = "ami-08c2048194fde1422";
    eu-west-1 = "ami-0ac83c4afcc9e6ecc";
    us-east-1 = "ami-0baa6fb5107677998";
  }
```
These are built from this expression:
https://github.com/input-output-hk/bitte/blob/ami/pkgs/ami.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137929
base-commit: ed4f741c9c7ff7d2283d216debd3a721fd1b6ec2
