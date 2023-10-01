From: "CharlzKlug" <CharlzKlug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feh viewer right-click crash
Date: Sun, 01 Oct 2023 17:20:01 +0000
Message-ID: <258444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258444
X-GitHub-Login: CharlzKlug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is buffer overflow and crash on right-click in the Feh image viewer.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install feh via `nix-shell -p feh`.
2. Run feh from console. Example: `feh some_image.jpg`.
3. Press a mouse right button and you get
```
*** buffer overflow detected ***: terminated
Aborted (core dumped)
```
### Expected behavior
When you press a mouse right button there must show a menu without buffer overflow.

### Additional context
The problem is in the function `feh_menu_draw_submenu_at` in the file `src/menu.c`. This function call `imlib_image_fill_polygon` function. After that produces buffer overflow and the application crashes.

A workaround is to edit `feh_menu_draw_submenu_at` like:
```
void feh_menu_draw_submenu_at(int x, int y, Imlib_Image dst, int ox, int oy)
{
        // Draw filled triangle
        x -= ox;
	y -= oy;

	imlib_context_set_image(dst);
	imlib_context_set_color(0, 0, 0, 255);

	for (int i= 0; i <= 3; i++) {
	  imlib_image_draw_line(x+i, y+3+i, x+i, y+9-i, 0);
	}
	  
	return;
}
```
### Notify maintainers
@viric @WilliButz @globin @Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
charlzk@nixos-test ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20230911.3a2786e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixos"`
 - channels(charlzk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258444
