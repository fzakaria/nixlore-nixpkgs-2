From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sish: 2.8.1 -> 2.9.2
Date: Wed, 14 Dec 2022 16:50:18 +0000
Message-ID: <206093.c1351759806@nixpkgs.nixlore.dev>
In-Reply-To: <206093@nixpkgs.nixlore.dev>
References: <206093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206093#issuecomment-1351759806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I test this?

```
[nix-shell:~/.cache/nixpkgs-review/pr-206093]$ sish   --ssh-address=:22 \
  --http-address=:80 \
  --https-address=:443 \
  --https=true \
  --https-certificate-directory=/ssl \
  --authentication-keys-directory=/pubkeys \
  --private-keys-directory=/keys \
  --bind-random-ports=false
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x20 pc=0xae6b2d]

goroutine 1 [running]:
github.com/antoniomika/sish/utils.loadKeys.func2({0x7fffc451908c, 0x8}, {0x0, 0x0}, {0xdc1c60?, 0xc000437ce0})
        github.com/antoniomika/sish/utils/utils.go:418 +0x4d
path/filepath.WalkDir({0x7fffc451908c, 0x8}, 0xc000593b70)
        path/filepath/path.go:482 +0x50
github.com/antoniomika/sish/utils.loadKeys()
        github.com/antoniomika/sish/utils/utils.go:417 +0xb0
github.com/antoniomika/sish/utils.WatchKeys()
        github.com/antoniomika/sish/utils/utils.go:349 +0x1d
github.com/antoniomika/sish/sshmuxer.Start()
        github.com/antoniomika/sish/sshmuxer/sshmuxer.go:62 +0x2c9
github.com/antoniomika/sish/cmd.runCommand(0x1581aa0?, {0xc803b2?, 0x8?, 0x8?})
        github.com/antoniomika/sish/cmd/sish.go:222 +0x17
github.com/spf13/cobra.(*Command).execute(0x1581aa0, {0xc0000360a0, 0x8, 0x8})
        github.com/spf13/cobra@v1.6.1/command.go:920 +0x847
github.com/spf13/cobra.(*Command).ExecuteC(0x1581aa0)
        github.com/spf13/cobra@v1.6.1/command.go:1044 +0x3bd
github.com/spf13/cobra.(*Command).Execute(...)
        github.com/spf13/cobra@v1.6.1/command.go:968
github.com/antoniomika/sish/cmd.Execute(...)
        github.com/antoniomika/sish/cmd/sish.go:217
main.main()
        github.com/antoniomika/sish/main.go:12 +0x25
```
