From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kinto.sh
Date: Thu, 10 Oct 2024 06:53:20 +0000
Message-ID: <137698.c2404192700@nixpkgs.nixlore.dev>
In-Reply-To: <137698@nixpkgs.nixlore.dev>
References: <137698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137698#issuecomment-2404192700
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used to use Kinto on Ubuntu to rebind the keys on my Mac keyboard to operate the same way they did on Mac OS (i.e. cmd+tab to switch windows, cmd+c to copy, ctrl+c to break).

When I moved to NixOS, I took a look at how Kinto works.   Bad news is it installs a  Python app into your home directory which kind of clashes the NixOS declarative philosophy.

Having tried a couple of alternatives, I settled on `keyd` in my `configuration.nix`.   With more effort on my part `input-remapper` might also have worked (it has a gui).

Here is my `configuration.nix` block in case it's of interest:
```nix
  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ]; # what goes into the [id] section, here we select all keyboard
        # extraConfig = builtins.readFile /home/deftdawg/source/meta-mac/keyd/kde-mac-keyboard.conf; # use includes when debugging, easier to edit in vscode
        extraConfig = ''
          # Make Apple keyboards work the same way on KDE as they do on MacOS
          [main]
          # Bind both "Cmd" keys to trigger the 'meta_mac' layer
          leftmeta = layer(meta_mac)
          rightmeta = layer(meta_mac)

          # By default meta_mac = Ctrl+<key>, except for mappings below
          [meta_mac:C]
          # Use alternate Copy/Cut/Paste bindings from Windows that won't conflict with Ctrl+C used to break terminal apps
          # Copy (works everywhere (incl. vscode term) except Konsole)
          c = C-insert
          # Paste
          v = S-insert
          # Cut
          x = S-delete

          # FIXME: for Konsole, we must create a shortcut in our default Konsole profile to bind Copy's Alternate to 'Ctrl+Ins'

          # Switch directly to an open tab (e.g., Firefox, VS Code)
          1 = A-1
          2 = A-2
          3 = A-3
          4 = A-4
          5 = A-5
          6 = A-6
          7 = A-7
          8 = A-8
          9 = A-9

          # Move cursor to the beginning of the line
          left = home
          # Move cursor to the end of the line
          right = end

          # As soon as 'tab' is pressed (but not yet released), switch to the 'app_switch_state' overlay
          tab = swapm(app_switch_state, A-tab)

          [app_switch_state:A]
          # Being in this state holds 'Alt' down allowing us to switch back and forth with tab or arrow presses
        '';
      };
    };
  };
```
