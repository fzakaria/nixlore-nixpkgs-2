From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caddy 2: custom plugins support
Date: Sun, 31 May 2020 20:56:34 +0000
Message-ID: <89268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89268
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be exposed `vendorSha256` and `plugins` options to allow generating and compiling Caddy v2 with additional plugins.

Example:

```nix
{ services.caddy = {
	enable = true;
	vendorSha256 = "0bm80sc65ac38jhfyaig2hw6dy76gvxpdfmck3i99vg1bbigp36l";
	plugins = [
		"github.com/mholt/caddy-webdav"
	];
	config = ''
		{
			order webdav last
		}

		http://localhost:10691 {
			respond "Hello, world!"
		}

		http://localhost:10690 {
			root * /tmp/
			webdav *
			log {
				output stderr
			}
		}
	'';
}; }

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89268
