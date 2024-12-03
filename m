From: "adamjames" <adamjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Tue, 03 Dec 2024 16:23:10 +0000
Message-ID: <118655.c2515018799@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-2515018799
X-GitHub-Login: adamjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was an issue logged against Ansible where an SSH session would hang when trying to execute a command in a similar way, also worked around by providing the flag: https://github.com/ansible/ansible/issues/66535. 

There's some additional explainers on https://serverfault.com/a/706543 (mind the comments and the old bugzilla report) that might prove useful in narrowing this down. A lot of issues seem to have come about because of unexpected (additional) requests for sudo auth.

_Edit_: In the SSHOPTS [definition](https://github.com/NixOS/nixpkgs/blob/4c9ca53890654b5e2fbb22ab8feb1842d81e01c1/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L451C78-L451C96) 

`SSHOPTS="$NIX_SSHOPTS -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o ControlPersist=60"`

I wonder if it's possible that the ControlPersist duration is being exceeded and that's not being handled gracefully? The intermittence of the failure made me think about whether this could be being shown up by a long-running build with a while between content updates - similar to [this one](https://github.com/ansible/ansible/issues/16731) in Ansible.
