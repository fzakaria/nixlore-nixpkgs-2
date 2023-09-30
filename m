From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab >=16.3.1 fails to start
Date: Sat, 30 Sep 2023 07:36:26 +0000
Message-ID: <255201.c1741705344@nixpkgs.nixlore.dev>
In-Reply-To: <255201@nixpkgs.nixlore.dev>
References: <255201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255201#issuecomment-1741705344
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution to my problem was to run the following command as root:
```sh
gitlab-rake \
  gitlab:db:configure \
  GITLAB_ROOT_PASSWORD="$(<'REDACTED')" \
  GITLAB_ROOT_EMAIL='REDACTED'
```
To find the proper things to pass to those environment-variable-looking things in place of `REDACTED`, check the output of the following command:
```sh
cat $(
  systemctl cat gitlab-db-config.service |
  grep ExecStart |
  cut -d= -f2
)
```
I'm guessing this has something to do with me having had to follow the instructions here: <https://docs.gitlab.com/ee/update/versions/gitlab_16_changes.html#undefined-column-error-upgrading-to-162-or-later>. Not sure though.

Either way, it works now, though I don't know why. I discovered this solution essentially by random chance after banging my head against the brick wall that is GitLab enough times.
