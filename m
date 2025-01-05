From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 05 Jan 2025 21:18:11 +0000
Message-ID: <242084.r2530965904@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#pullrequestreview-2530965904
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The module and the test are broken. [Fixups](https://github.com/erikarvstedt/nixpkgs/commits/paperless-backup-master-ea-4/).
Fetch with:
```bash
git fetch https://github.com/erikarvstedt/nixpkgs paperless-backup-master-ea-4
git log ..FETCH_HEAD
```

Further remarks. Medium prio, so ignore if you want to get this merged fast:
I agree [with @Atemu](https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1900919363) that `pre/postScript` is redudant. There are many ways to achieve this without extra options, most notably so:
```nix
systemd.services.paperless-exporter = {
  preStart = "...";
  postStart = "...";
}
```

Also, like @Atemu [mentioned before](https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1900924381), needless log output is annoying and doesn't fit the style of other NixOS services.
The exporter prints `Running pre/post script` even when no pre/post script is run. We should remove this kind of output entirely.

When using `pre/postStart = "...";`, systemd always shows which stage is currently running and the log shows the offending stage on failures. So [diagnosability](https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1901522328) is fine.
