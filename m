From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: improve JRE handling
Date: Sat, 27 Mar 2021 22:46:31 +0000
Message-ID: <117809.c808813018@nixpkgs.nixlore.dev>
In-Reply-To: <117809@nixpkgs.nixlore.dev>
References: <117809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117809#issuecomment-808813018
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it's not transient:

```
machine # [   21.094467] graylogctl[999]: which: no java in (/nix/store/b86fbamwswj596c1md5f0sh0a5wsbz8x-which-2.21/bin:/nix/store/yyw2db5czblg7k86py43x0628w157p8x-procps-3.3.16/bin:/nix/store/15gmaah0dihis48xpr4nlm50giwlv403-libressl-3.2.5-nc/bin:/nix/store/9fkdn82nzxgkxyax3m9qdh2knj7apaa5-coreutils-8.32/bin:/nix/store/7nx8fqzpi5nsbi07md1qb1gbf9fscf9i-findutils-4.7.0/bin:/nix/store/ia1dn8zyi07phxkx02c0wwqc7v7c54nl-gnugrep-3.6/bin:/nix/store/ij7k48dhdrda13gcp3lbpi507b2awnmr-gnused-4.8/bin:/nix/store/caz5k18ar764161b0amywc002cp39lgx-systemd-247.3/bin:/nix/store/b86fbamwswj596c1md5f0sh0a5wsbz8x-which-2.21/sbin:/nix/store/yyw2db5czblg7k86py43x0628w157p8x-procps-3.3.16/sbin:/nix/store/15gmaah0dihis48xpr4nlm50giwlv403-libressl-3.2.5-nc/sbin:/nix/store/9fkdn82nzxgkxyax3m9qdh2knj7apaa5-coreutils-8.32/sbin:/nix/store/7nx8fqzpi5nsbi07md1qb1gbf9fscf9i-findutils-4.7.0/sbin:/nix/store/ia1dn8zyi07phxkx02c0wwqc7v7c54nl-gnugrep-3.6/sbin:/nix/store/ij7k48dhdrda13gcp3lbpi507b2awnmr-gnused-4.8/sbin:/nix/store/caz5k18ar764161b0amywc002cp39lgx-systemd-247.3/sbin)
machine: waiting for TCP port 9000
machine # [   21.532366] graylogctl[995]: Running graylog-server ...
machine # [   21.540196] graylogctl[995]: Unrecognized VM option 'UseConcMarkSweepGC'
machine # [   21.541386] graylogctl[995]: Error: Could not create the Java Virtual Machine.
machine # [   21.542246] graylogctl[995]: Error: A fatal exception has occurred. Program will exit.
machine # [   21.545431] systemd[1]: graylog.service: Main process exited, code=exited, status=1/FAILURE
machine # [   21.546462] systemd[1]: graylog.service: Failed with result 'exit-code'.
machine # [   21.547379] systemd[1]: graylog.service: Consumed 222ms CPU time, no IO, received 1.0K IP traffic, sent 1.4K IP traffic.

```
