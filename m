From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-ls: 0.7.0 -> 0.11.0, switch to buildGoModule
Date: Tue, 03 Nov 2020 02:44:11 +0000
Message-ID: <102563.c720875195@nixpkgs.nixlore.dev>
In-Reply-To: <102563@nixpkgs.nixlore.dev>
References: <102563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102563#issuecomment-720875195
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bhipple/.cache/nixpkgs-review/pr-102563/build.nix
builder for '/nix/store/n61ca2204r8vbi0xmmmsdvx7r90200q0-terraform-ls-0.8.0.drv' failed with exit code 1; last 10 log lines:
  ok       github.com/hashicorp/terraform-ls/internal/terraform/addrs      0.003s
  === RUN   TestExec_timeout
      exec_test.go:71: error fetching checksums: Get "https://releases.hashicorp.com/terraform/0.13.1/terraform_0.13.1_SHA256SUMS": dial tcp: lookup releases.hashicorp.com on [::1]:53: read udp [::1]:43802->[::1]:53: read: connection refused
  --- FAIL: TestExec_timeout (0.00s)
  === RUN   TestExec_cancel
      exec_test.go:71: error fetching checksums: Get "https://releases.hashicorp.com/terraform/0.13.1/terraform_0.13.1_SHA256SUMS": dial tcp: lookup releases.hashicorp.com on [::1]:53: read udp [::1]:55281->[::1]:53: read: connection refused
  --- FAIL: TestExec_cancel (0.00s)
  FAIL
  FAIL      github.com/hashicorp/terraform-ls/internal/terraform/exec       0.008s
  FAIL
cannot build derivation '/nix/store/acnc7gzrip1ffzyjwb2lk89rzriblxiy-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 0.0 MiB DL]
```
Can you rebuild your FOD with `--check` to see if it's reproducible for you?
