From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium seems blurry since 81 -> 83 update
Date: Thu, 04 Jun 2020 22:50:06 +0000
Message-ID: <89512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89512
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Recently, the version of Chromium in nixpkgs was updated from version 81.0.4044.138 to 83.0.4103.61, seemingly in commit <https://github.com/NixOS/nixpkgs/commit/cdd95a9625a16827717d8a762eb080334b5ce78a>. For me, this update seems to have caused Chromium to render everything blurrily.

I took some screen-captures of pages viewed in the old and new versions of Chromium to compare (running the old Chromium as `/nix/var/nix/profiles/system-<N>-link/sw/bin/chromium` and otherwise using the current system generation for both, in case that matters), and it looks as though the new Chromium is up-scaling everything slightly — e.g., GitHub issues lists are very slightly wider.

The blurring effect is very noticeable on PDF files and on some images but is much more subtle on text. Images displayed with the HTML `img` element seem to be blurred more than images displayed with the CSS `background-image` property, which are blurred only slightly.

## Screenshots
All these screen-captures were taken with the browser zoom at 100% and show the same webpage (or PDF file) rendered in Chromium 81 (top or left) and Chromium 83 (bottom or right). (The blue and red lines were added by me for clarity.)

### Normal text on the Web (from [(1)](https://github.com/NixOS/nixpkgs/issues?page=501&q=is%3Aissue+is%3Aclosed)):

Click to expand
![GitHub issues](https://user-images.githubusercontent.com/3662816/83813965-f51b9500-a6ad-11ea-9bc7-5e083b36d07b.png)
#### Full size (one can view these in new tabs, zoom in, and switch between them to see the "up-scaling")
![GitHub issues (Chromium 81)](https://user-images.githubusercontent.com/3662816/83817092-7295d400-a6b3-11ea-906f-b653aeef7688.png)
![GitHub issues (Chromium 83)](https://user-images.githubusercontent.com/3662816/83817088-6f9ae380-a6b3-11ea-9a0a-1fc5eb0acb03.png)

### Text in a PDF file on disk (from [(2)](https://www.jstor.org/stable/j.ctt7sd01)):

Click to expand
![Chromium PDF rendering](https://user-images.githubusercontent.com/3662816/83814858-a3273f00-a6ae-11ea-8d68-fbb23911225b.png)

### An image displayed as an HTML `img` (from [(3)](https://wiki.debian.org)):

Click to expand
Note that the image is rendered as one pixel wider on each side by Chromium 83 than by Chromium 81.

![The banner on the front page of the Debian wiki](https://user-images.githubusercontent.com/3662816/83816339-b5ef4300-a6b1-11ea-8b77-cbb16a9c7713.png)

### Another image displayed as an HTML `img` (from [(4)](https://www.gunnerkrigg.com/?p=708)):

Click to expand
![A panel from a webcomic](https://user-images.githubusercontent.com/3662816/83816482-023a8300-a6b2-11ea-954e-59850ccf84db.png)

### An image displayed as a CSS `background-image` (from [(5)](https://play.google.com/books/reader?id=hEF-BAAAQBAJ&pg=GBS.PA874)):

Click to expand
![Google Play Books](https://user-images.githubusercontent.com/3662816/83816577-3ca42000-a6b2-11ea-900a-815a96efcd32.png)

## Notify maintainers
 @primeos @thefloweringash @bendlas

## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43-hardened, NixOS, 20.09pre228204.467ce5a9f45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre228204.467ce5a9f45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [chromium]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89512
