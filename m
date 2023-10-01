From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab >=16.3.1 fails to start
Date: Sun, 01 Oct 2023 07:42:20 +0000
Message-ID: <255201.c1741992621@nixpkgs.nixlore.dev>
In-Reply-To: <255201@nixpkgs.nixlore.dev>
References: <255201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255201#issuecomment-1741992621
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't think it is, because `gitlab-db-config.service` doesn't seem to involve `jq` at all. Like, the output of the second command I posted for me is:
```bash
#!/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash
set -o errexit -o pipefail -o nounset
shopt -s inherit_errexit
umask u=rwx,g=rx,o=

initial_root_password="$(<'REDACTED')"
/nix/store/l0i9pph0kk6r3vy489nva777m1xgg00b-gitlab-rake/bin/gitlab-rake gitlab:db:configure GITLAB_ROOT_PASSWORD="$initial_root_password" \
                                                   GITLAB_ROOT_EMAIL='REDACTED' > /dev/null
```
