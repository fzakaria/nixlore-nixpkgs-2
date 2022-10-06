From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix flake not working in git repository with LFS
Date: Thu, 06 Oct 2022 19:24:54 +0000
Message-ID: <137998.c1270577286@nixpkgs.nixlore.dev>
In-Reply-To: <137998@nixpkgs.nixlore.dev>
References: <137998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137998#issuecomment-1270577286
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also hit this.
I've specified `git+ssh://gitea@myrepo.tld/reivilibre/myname.git?ref=master&rev=f62d1a318184e32f9f30b42683566d18d341bddb` as the url of one of my flake inputs and then tried to `nix flake lock`.

```
git-lfs/3.1.4 (3.1.4; linux amd64; go 1.17.13; git v3.1.4)
git version 2.36.2

$ git-lfs filter-process
Error downloading object: assets/sfx/Happy/file-sounds-1079-cheerful-1.ogg (16a6034): Smudge error: Error downloading assets/sfx/Happy/file-sounds-1079-cheerful-1.ogg (16a6034bd3e04143907b5b97b6414f93fdea445181ae759e0f4f7e2d29df6324): batch request: missing protocol: ""

missing protocol: ""
github.com/git-lfs/git-lfs/errors.New
        github.com/git-lfs/git-lfs/errors/errors.go:62
github.com/git-lfs/git-lfs/lfshttp.(*Client).NewRequest
        github.com/git-lfs/git-lfs/lfshttp/client.go:134
github.com/git-lfs/git-lfs/lfsapi.(*Client).NewRequest
        github.com/git-lfs/git-lfs/lfsapi/client.go:13
github.com/git-lfs/git-lfs/tq.(*tqClient).Batch
        github.com/git-lfs/git-lfs/tq/api.go:84
github.com/git-lfs/git-lfs/tq.Batch
        github.com/git-lfs/git-lfs/tq/api.go:43
github.com/git-lfs/git-lfs/tq.(*TransferQueue).enqueueAndCollectRetriesFor
        github.com/git-lfs/git-lfs/tq/transfer_queue.go:559
github.com/git-lfs/git-lfs/tq.(*TransferQueue).collectBatches.func1
        github.com/git-lfs/git-lfs/tq/transfer_queue.go:453
runtime.goexit
        runtime/asm_amd64.s:1581
batch request
github.com/git-lfs/git-lfs/errors.newWrappedError
        github.com/git-lfs/git-lfs/errors/types.go:229
github.com/git-lfs/git-lfs/errors.Wrap
        github.com/git-lfs/git-lfs/errors/errors.go:74
github.com/git-lfs/git-lfs/tq.(*tqClient).Batch
        github.com/git-lfs/git-lfs/tq/api.go:86
github.com/git-lfs/git-lfs/tq.Batch
        github.com/git-lfs/git-lfs/tq/api.go:43
github.com/git-lfs/git-lfs/tq.(*TransferQueue).enqueueAndCollectRetriesFor
        github.com/git-lfs/git-lfs/tq/transfer_queue.go:559
github.com/git-lfs/git-lfs/tq.(*TransferQueue).collectBatches.func1
        github.com/git-lfs/git-lfs/tq/transfer_queue.go:453
runtime.goexit
        runtime/asm_amd64.s:1581
Error downloading assets/sfx/Happy/file-sounds-1079-cheerful-1.ogg (16a6034bd3e04143907b5b97b6414f93fdea445181ae759e0f4f7e2d29df6324)
github.com/git-lfs/git-lfs/errors.newWrappedError
        github.com/git-lfs/git-lfs/errors/types.go:229
github.com/git-lfs/git-lfs/errors.Wrapf
        github.com/git-lfs/git-lfs/errors/errors.go:85
github.com/git-lfs/git-lfs/lfs.(*GitFilter).downloadFile
        github.com/git-lfs/git-lfs/lfs/gitfilter_smudge.go:120
github.com/git-lfs/git-lfs/lfs.(*GitFilter).Smudge
        github.com/git-lfs/git-lfs/lfs/gitfilter_smudge.go:79
github.com/git-lfs/git-lfs/commands.smudge
        github.com/git-lfs/git-lfs/commands/command_smudge.go:128
github.com/git-lfs/git-lfs/commands.filterCommand
        github.com/git-lfs/git-lfs/commands/command_filter_process.go:123
github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra.(*Command).execute
        github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra/command.go:766
github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra.(*Command).ExecuteC
        github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra/command.go:852
github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra.(*Command).Execute
        github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra/command.go:800
github.com/git-lfs/git-lfs/commands.Run
        github.com/git-lfs/git-lfs/commands/run.go:107
main.main
        github.com/git-lfs/git-lfs/git-lfs.go:34
runtime.main
        runtime/proc.go:255
runtime.goexit
        runtime/asm_amd64.s:1581
Smudge error
github.com/git-lfs/git-lfs/errors.newWrappedError
        github.com/git-lfs/git-lfs/errors/types.go:229
github.com/git-lfs/git-lfs/errors.NewSmudgeError
        github.com/git-lfs/git-lfs/errors/types.go:315
github.com/git-lfs/git-lfs/lfs.(*GitFilter).Smudge
        github.com/git-lfs/git-lfs/lfs/gitfilter_smudge.go:88
github.com/git-lfs/git-lfs/commands.smudge
        github.com/git-lfs/git-lfs/commands/command_smudge.go:128
github.com/git-lfs/git-lfs/commands.filterCommand
        github.com/git-lfs/git-lfs/commands/command_filter_process.go:123
github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra.(*Command).execute
        github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra/command.go:766
github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra.(*Command).ExecuteC
        github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra/command.go:852
github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra.(*Command).Execute
        github.com/git-lfs/git-lfs/vendor/github.com/spf13/cobra/command.go:800
github.com/git-lfs/git-lfs/commands.Run
        github.com/git-lfs/git-lfs/commands/run.go:107
main.main
        github.com/git-lfs/git-lfs/git-lfs.go:34
runtime.main
        runtime/proc.go:255
runtime.goexit
        runtime/asm_amd64.s:1581
```

Did you ever manage to resolve this?
