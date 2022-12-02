From: "Prism019" <Prism019@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK3 and GTK4 applications fail to display Noto CJK fonts.
Date: Fri, 02 Dec 2022 21:59:01 +0000
Message-ID: <204181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204181
X-GitHub-Login: Prism019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Noto CJK fonts show up as either hollow or filled squares in GTK applications, and cause Gnome Font Viewer to segfault when selected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Activate a system configuration with `fonts.fonts` including `noto-fonts-cjk-sans`.
2. Open `gnome-font-viewer`
3. Select `Noto Sans CJK JP`

### Expected behavior
The font displays normally. Gnome Font Viewer does not segfault.

### Screenshots

![image](https://user-images.githubusercontent.com/7096478/205387953-8283f3b5-68f0-4bc6-8e91-a46129136d24.png)
Noto Sans displays properly,
![image](https://user-images.githubusercontent.com/7096478/205388047-bae7a1de-b6bd-434c-9f3f-be06b711639b.png)
Noto Sans CJK fonts do not.

### Additional context

Log from `gnome-font-viewer`:
```
(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.435: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Bold 9.9990234375'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.435: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.435: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.436: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Bold 9.9990234375'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.436: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.436: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.437: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP 9.9990234375'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.437: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.437: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.437: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP 9.9990234375'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.437: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.437: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.542: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.542: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.542: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.543: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.543: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.543: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.548: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.548: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.548: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.549: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.549: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.549: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.551: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.551: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.551: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.552: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.552: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:47.552: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.159: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.159: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.159: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.159: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.159: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.159: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.161: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.161: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.161: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.161: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.161: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.161: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.163: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.163: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.163: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.163: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.163: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.163: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.165: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.165: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.165: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.165: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.165: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.165: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.167: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.167: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.167: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.167: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.167: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.167: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.169: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.169: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.169: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.170: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.170: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.170: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.171: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.171: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.172: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.172: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK HK Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.172: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.172: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.175: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.175: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.175: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.176: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.176: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.176: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.406: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.406: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.406: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.406: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.406: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.406: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.408: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.408: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.408: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.408: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.408: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.408: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.410: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.410: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.410: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.410: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.410: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.410: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.412: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.412: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.412: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.412: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.412: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.412: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.414: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.414: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.414: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.414: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.414: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.414: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.416: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.416: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.416: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.416: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.416: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.416: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.417: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.417: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.417: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.418: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.418: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.418: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.419: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.419: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.419: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.420: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.420: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.420: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.421: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.421: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.421: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.421: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.421: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.422: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.423: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.423: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.423: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.423: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK KR Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.423: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.423: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.425: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.425: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.425: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.425: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.425: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.425: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.427: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.427: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.427: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.427: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.427: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.427: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.429: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.429: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.429: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.429: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.429: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.429: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.430: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.430: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.430: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.431: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.431: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.431: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.432: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.432: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.432: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.432: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.433: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.433: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.434: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.434: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.434: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.434: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.434: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.434: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.436: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.436: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.436: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.436: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK SC Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.436: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.436: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.437: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.437: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.437: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.438: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.438: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.438: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.439: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.439: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.439: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.439: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Bold 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.439: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.439: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.441: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.441: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.441: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.441: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Heavy 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.441: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.441: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.443: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.443: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.443: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.443: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.443: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.443: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.445: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.445: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.445: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.445: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Medium 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.445: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.445: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.447: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.447: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.447: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.447: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Semi-Light 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.447: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.447: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.449: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.449: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.449: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.449: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK TC Thin 96'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.449: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:18:52.449: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:20:08.814: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP 8.3330078125'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:20:08.814: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:20:08.814: scaled_font status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:20:08.814: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans CJK JP 8.3330078125'

(gnome-font-viewer:3025619): Pango-WARNING **: 13:20:08.814: font_face status is: file not found

(gnome-font-viewer:3025619): Pango-WARNING **: 13:20:08.814: scaled_font status is: file not found

(gnome-font-viewer:3025619): GLib-GObject-CRITICAL **: 13:20:17.774: g_value_get_string: assertion 'G_VALUE_HOLDS_STRING (value)' failed
Segmentation fault (core dumped)
```
### Notify maintainers
Gnome: @bobby285271 @hedning @dasj19 @maxeaubrey + @7c6f434c
Noto Fonts CJK Sans: @Mathnerd314 @emilazy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.8, NixOS, 22.11 (Raccoon), 22.11.20221130.596a8e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/qwgw2b19ga8dr7c6wfpd6p87bdjyrnha-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204181
