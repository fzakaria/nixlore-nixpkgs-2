From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MuPDF thinks it wasn't built with a new-enough FreeGLUT, yet there doesn't appear to exist a new-enough FreeGLUT for it
Date: Tue, 17 Nov 2020 02:59:02 +0000
Message-ID: <104017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104017
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Although the Nix expression for [MuPDF](https://mupdf.com) does provide FreeGLUT to its build— https://github.com/NixOS/nixpkgs/blob/3bf2464a68ee3f9c258cd503078c7e6c0f5349b4/pkgs/applications/misc/mupdf/default.nix#L53 —`mupdf-gl` issues the following warning when run—
> warning: This version of MuPDF has been built WITHOUT clipboard or unicode input support!
> warning: Please file a complaint with your friendly local distribution manager.

—which, grepping the source code, I see is issued [if a macro `FREEGLUT` is not defined or `GLUT_API_VERSION` is less than 6](https://git.ghostscript.com/?p=mupdf.git;a=blob;f=platform/gl/gl-ui.c;h=838ce61ade8acfc550e1d8409cf93f7bba0e9b63;hb=HEAD#l399). Grepping the source of the FreeGLUT version that nixpkgs provides, 3.2.1, the only mention I see of `GLUT_API_VERSION` is the following at [line 123 of its file `include/GL/freeglut_std.h`](https://sourceforge.net/p/freeglut/code/HEAD/tree/tags/FG_3_2_1/include/GL/freeglut_std.h#l123):
```c
#define  GLUT_API_VERSION     4
```

3.2.1 seems to be the most recent version of FreeGLUT, so I'm afraid I don't know what MuPDF is thinking to expect a `GLUT_API_VERSION` of 6 or higher.

**Expected behavior**
`mupdf-gl` should run without issuing warnings about its packaging.

**Notify maintainers**
@vrthra and @fpletz as package maintainers for MuPDF, @wamserma who recently updated the MuPDF expression, and @bjornfor as package maintainer for FreeGLUT

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75-hardened, NixOS, 21.03pre251971.a371c107116 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre251971.a371c107116"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [mupdf] # and freeglut?
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104017
