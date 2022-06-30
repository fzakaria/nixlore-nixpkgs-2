From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Thu, 30 Jun 2022 20:08:55 +0000
Message-ID: <178507.c1171629376@nixpkgs.nixlore.dev>
In-Reply-To: <178507@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#issuecomment-1171629376
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Discord with OpenASAR is broken:
```sh
nix-shell › Discord      
[OpenAsar > Init] OpenAsar unstable-2022-06-10
[OpenAsar > Settings] /home/mihai/.config/discord/settings.json {}
[OpenAsar > BuildInfo] { releaseChannel: 'stable', version: '0.0.18' }
[OpenAsar > Modules] Checking
[OpenAsar > Modules] Update: discord_desktop_core 0 -> 1
[OpenAsar > Modules] Update: discord_utils 0 -> 1
[OpenAsar > Modules] Failed install discord_desktop_core Error: spawn unzip ENOENT
    at Process.ChildProcess._handle.onexit (internal/child_process.js:269:19)
    at onErrorNT (internal/child_process.js:465:16)
    at processTicksAndRejections (internal/process/task_queues.js:80:21) {
  errno: -2,
  code: 'ENOENT',
  syscall: 'spawn unzip',
  path: 'unzip',
  spawnargs: [
    '-o',
    '/home/mihai/.config/discord/0.0.18/modules/pending/discord_desktop_core-1.zip',
    '-d',
    '/home/mihai/.config/discord/0.0.18/modules/discord_desktop_core'
  ]
}
[OpenAsar > Modules] Finished discord_desktop_core@1
```

Reading up on the error message, I decided to `nix shell nixpkgs#unzip` and try again:
```sh
nix-shell › Discord
[OpenAsar > Init] OpenAsar unstable-2022-06-10
[OpenAsar > Settings] /home/mihai/.config/discord/settings.json {}
[OpenAsar > BuildInfo] { releaseChannel: 'stable', version: '0.0.18' }
[OpenAsar > Modules] Checking
[OpenAsar > Modules] Update: discord_desktop_core 0 -> 1
[OpenAsar > Modules] Update: discord_utils 0 -> 1
[OpenAsar > Modules] Finished discord_desktop_core@1
[OpenAsar > Modules] Failed install discord_utils lchmod (file attributes) error: Operation not supported
lchmod (file attributes) error: Operation not supported
```
and it keeps doing this over and over.

#### Nixpkgs rev: `16de63fcc54e88b9a106a603038dd5dd2feb21eb`
