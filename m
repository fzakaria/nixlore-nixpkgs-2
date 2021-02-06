From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox hardware video acceleration failes due to missing kcmp() system call
Date: Sat, 06 Feb 2021 23:06:14 +0000
Message-ID: <112082.c774556973@nixpkgs.nixlore.dev>
In-Reply-To: <112082@nixpkgs.nixlore.dev>
References: <112082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112082#issuecomment-774556973
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

> Sounds OK at a quick look, but it would be nice to test it fixes the acceleration before merging that. (even though it seems more about mesa using the syscall than about firefox)

Good call. I retested everything with the same settings with and without `CHECKPOINT_RESTORE` and the only difference at the moment is that without it Mesa complains when starting Firefox:

```
amdgpu: os_same_file_description couldn't determine if two DRM fds reference the same file description.
If they do, bad things may happen!
```

But VA-API works in both cases despite the ominous warning. I could have _sworn_ it didn't until I changed the kernel settings. :confused:  

So we might want to enable `kcmp()` anyway to not subtly break Mesa, but for my issue it turned out to be a red herring...
