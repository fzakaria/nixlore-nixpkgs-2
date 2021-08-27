From: "sovereigndigitool" <sovereigndigitool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud Theming Favicon Resets when nextcloud-update-plugins
Date: Fri, 27 Aug 2021 11:25:38 +0000
Message-ID: <135899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135899
X-GitHub-Login: sovereigndigitool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A custom favicon set in `Nextcloud Admin > Settings > Administration > Theming` resets itself regularly. My theory is that this occurs every time a plugin is updated through the `nextcloud-update-plugins.service`. Interestingly, the favicon is only reset to the default favicon on the landing page, as soon as you log in the custom favicon is displayed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Nextcloud Module
2. Set up custom favicon in theming
3. Wait until it is reset to the default favicon automatically

### Expected behavior
A custom favicon should stay the favicon on all pages constantly.

### Additional context

When the problem occurs, on the landing page the browser developer tools shows this HTML
```
<link rel="icon" href="/core/img/favicon.ico">
```
When logging in it shows this HTML
```
<link rel="icon" href="/apps/theming/favicon/settings?v=28">
```
When again setting up the favicon in Settings, on the landing page it shows this HTML
```
<link rel="icon" href="/apps/theming/favicon?v=30">
```
Until it resets automatically again. This cycle continues...

### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135899
