From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some Qt applications randomly stop getting keyboard inputs
Date: Fri, 29 Oct 2021 16:33:31 +0000
Message-ID: <143695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143695
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I upgraded last night my nixos unstable. Since then I've a strange behavior that happens from time to time, but quite regularly (it maybe occurred on 20 applications today, but I noticed it only 4-5 times realizing that many applications were blocked): I can't type anymore any text on the applications, it's like if the keyboard is not working. But when I go to another application, it works again!

I had this problem with Okular, Konsole, RaySession (freshly "packaged"), but Firefox seems not to be impacted… so I guess it's a Qt problem. When I don't use an application during a long time it usually finishes to be impacted. Like right now I opened maybe 5 hours ago 3 Konsole, they all lost keyboard access. I also opened maybe 2 hours ago 2 other Konsole, and they still work fine. Also, on the 5 pdf opens with Okular this afternoon, 4 of them are blocked (can't search, can't navigate with keys…).

When typing `journalctl -b -e` I see a single line:

```
oct. 29 18:17:53 me xsession[41061]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 4429, resource id: 71303173, major code: 18 (ChangeProperty), minor code: 0
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade to latest unstable `a4bf4434570`, with a plasma session
2. Open multiple Konsole, Okular...
3. Wait a bit. At some point you should not be able to type any command or do any search in some of them. But the application is not frozen: mouse is still working. Only one solution to get keyboard back: restart the app.

### Notify maintainers
@NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143695
