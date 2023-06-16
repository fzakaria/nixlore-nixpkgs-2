From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.7.9 -> 1.18.4
Date: Fri, 16 Jun 2023 22:05:53 +0000
Message-ID: <237626.c1595368689@nixpkgs.nixlore.dev>
In-Reply-To: <237626@nixpkgs.nixlore.dev>
References: <237626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237626#issuecomment-1595368689
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that Etcher displays a blank screen whatever the version of Electron is on my machine. @Jared-Prime does this happen on your side?

Fixed by adding udev to runtime dependencies. Flashing images doesn't work, though.

```
The elevated process died unexpectedly
```

```bash
gui.js:37 error Error: Command failed: cd "/home/weijia/Documents/nixpkgs"; "/run/wrappers/bin/pkexec" --disable-internal-agent /nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/bash -c "echo SUDOPROMPT; bash '/tmp/etcher/balena-etcher-electron-b3a51e7baa85.cmd'"
.electron-wrapped: ../binding.c:595: get_aligned_buffer: Assertion `(napi_create_external_buffer(env, size, ptr, free_aligned, ((void *)0), &buffer)) == napi_ok' failed.
/tmp/etcher/balena-etcher-electron-b3a51e7baa85.cmd: line 92: 46012 Aborted                 (core dumped) '/nix/store/8xyla18biqyssln3jpibhkgw8kvswlgg-electron-25.1.1/lib/electron/.electron-wrapped' '/nix/store/h9g0vy5hvzkq9znrjsnblq07gl58s1bw-etcher-1.18.4/share/etcher/resources/app/generated/child-writer.js'
```
