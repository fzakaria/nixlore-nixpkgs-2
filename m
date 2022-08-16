From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-actions executable updated itself
Date: Tue, 16 Aug 2022 17:54:29 +0000
Message-ID: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

I was running the `services.github-runner` service and the service managed to update itself and doesn't work anymore.

Despite our NixOS service passing the `--disableupdate` flag the service will attempt to update itself 30 days after any new release is out. See https://github.blog/changelog/2022-02-01-github-actions-self-hosted-runners-can-now-disable-automatic-updates/ for details.

TODO:
- [ ] Document that **all** updates to the `github-runner` package should be backported, always, probably without exception (similar to how we **always** update `youtube-dl` and the policies we have that allow for this)
- [ ] Add a warning/note to `services.github-runner.enable` (or some other suitable place) that users need to keep up to date with the latest software

### Notify maintainers

@veehaitch @newAM

cc @winterqt because she's always so helpful and I appreciated her discussing this with me :smile:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187009
