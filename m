From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Passbolt
Date: Sat, 21 Jun 2025 23:12:13 +0000
Message-ID: <227484.c2993812495@nixpkgs.nixlore.dev>
In-Reply-To: <227484@nixpkgs.nixlore.dev>
References: <227484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227484#issuecomment-2993812495
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't made much progress, I did patch some paths that needed to be writable to `/run/user/1000` for logs, cache files because the CLI needs them.

I've tried again and updating to `v5.2.0` (latest release), but I still encounter the same loading error for the same plugin as for `v4.9.1`.

A plugin is said to be missing from `cakephp` plugin loading process, this is the plugin (https://github.com/lorenzo/cakephp-email-queue).

I'm not sure what is wrong with the plugin loading code, it tries to load :
- `vendor/lorenzo/cakephp-email-queue/src/Plugin.php`
- `vendor/lorenzo/cakephp-email-queue/src/EmailQueuePlugin.php`
- `plugins/EmailQueue`

All the files above do not exist.

The only file that exists is :
- `vendor/lorenzo/cakephp-email-queue/src/EmailQueue.php`

I've tried copying this file and renaming it but this doesn't seem to workaround the issue.
The CLI errors out with 255 error code. I'm not sure if this is the proper way to fix it.

`strace` logs showing the issue in detail :

<pre lang=php>
access("/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../lorenzo/cakephp-email-queue/src/Plugin.php", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../lorenzo/cakephp-email-queue/src/EmailQueuePlugin.php", F_OK) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../cakephp/cakephp/src/Core/App.php", {st_mode=S_IFREG|0444, st_size=8178, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/cakephp/cakephp/src/Core/App.php", O_RDONLY) = 4
newfstatat(4, "", {st_mode=S_IFREG|0444, st_size=8178, ...}, AT_EMPTY_PATH) = 0
read(4, "<?php\ndeclare(strict_types=1);\n\n"..., 8178) = 8178
close(4)                                = 0
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/plugins/EmailQueue", 0x7ffe56553f90, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../cakephp/cakephp/src/Core/Exception/MissingPluginException.php", {st_mode=S_IFREG|0444, st_size=736, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../cakephp/cakephp/src/Core/Exception", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/cakephp/cakephp/src/Core/Exception/MissingPluginException.php", O_RDONLY) = 4
</pre>

This is the exact error, I run into when launching the CLI
```php
error: [Cake\Core\Exception\MissingPluginException] Plugin `EmailQueue` could not be found. in /nix/store/j44fq8vfibpbmprdlqwjjz86h4lggrh6-passbolt_api-5.2.0/vendor/cakephp/cakephp/src/Core/PluginCollection.php on line 190
```
