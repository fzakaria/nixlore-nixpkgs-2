From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 01 May 2021 02:47:03 +0000
Message-ID: <119132.c830495710@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-830495710
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one question, have you tried running the release with a systemd service?

I'm asking because I'm running into a weird situation where I can start the release with the command line. But for some reason the systemd service keeps on craching with a weird error. It seems to be a problem with the file system being read only, but I can't figure out which path it's trying to write. This is what I have in the logs
```
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]: lvl=error msg=GenServer :disksup terminating
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]: ** (ArgumentError) argument error
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]:     :erlang.port_close(#Port<0.36>)
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]:     (os_mon 2.6.1) disksup.erl:169: :disksup.terminate/2
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]:     (stdlib 3.14.2) gen_server.erl:727: :gen_server.try_terminate/3
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]:     (stdlib 3.14.2) gen_server.erl:912: :gen_server.terminate/10
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]:     (stdlib 3.14.2) proc_lib.erl:226: :proc_lib.init_p_do_apply/3
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]: Last message: :timeout
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]: State: [data: [{'OS', {:unix, :linux}}, {'Timeout', 1800000}, {'Threshold', 80}, {'DiskData', []}]]
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313461]: [os_mon] cpu supervisor port (cpu_sup): Erlang has closed
May 01 02:41:51 hetzner-AX41-UEFI-ZFS-NVME union[3313283]: lvl=info msg=Application os_mon exited: shutdown
```
I've verified that RELEASE_TMP is set to `/tmp`
I've verified that `ReadWriteWaths = "/run/postgresql"` (checked that this is where the postgres socket is)
I've configured the tz data directory to be the same as StateDirectory.
The RELEASE_COOOKIE is set, and so is the secret key base.
The HTTP_PORT is set as well (to 4080).

If you know a way to inspect the sys calls, or if you have some insights in debugging a similar issue, I'm interested.
I can't find the crash.dump anywhere. If you know where it gets written to, I'm interested.
