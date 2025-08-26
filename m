From: "xNefas" <xNefas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: WinApps
Date: Tue, 26 Aug 2025 15:13:43 +0000
Message-ID: <226025.c3224605827@nixpkgs.nixlore.dev>
In-Reply-To: <226025@nixpkgs.nixlore.dev>
References: <226025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226025#issuecomment-3224605827
X-GitHub-Login: xNefas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, no luck with running it under Niri with the usual [xwayland-satellite](https://github.com/YaLTeR/niri/wiki/Xwayland#using-xwayland-satellite) procedure yielded very buggy results, but I do have docker set up correctly thanks to WinApps. Now I just need to see if installing an application manually through the noVNC browser interface allows Winapps to work.

I got close though!
```
env DISPLAY=:1 winapps-setup --user
################################################################################
#                                                                              #
#                            WinApps Install Wizard                            #
#                                                                              #
################################################################################

[WARNING] You are running a WinApps installation located outside of default location '/nix/store/06260mfmdip5f89apfi2fywqvhc3w1cs-winapps-0-unstable-2025-07-02/src'. A new installation will be created.
[WARNING] You might want to remove your old installation on '/nix/store/06260mfmdip5f89apfi2fywqvhc3w1cs-winapps-0-unstable-2025-07-02/bin'.
Installing WinApps.
Attempting to load WinApps configuration file... Done!
Checking whether dependencies are installed... Done!
Checking container status... Done!
Checking for an open RDP Port on Windows... Done!
Attempting to establish a Remote Desktop connection with Windows... Done!
Checking for installed Windows applications... Failed!

ERROR: APPLICATION QUERY FAILURE.
Failed to query Windows for installed applications.
--------------------------------------------------------------------------------
Please view the log at /home/xnefas/.local/share/winapps/FreeRDP_Scan_20250826_1709_272224246.log.
You can try increasing the APP_SCAN_TIMEOUT in /home/xnefas/.config/winapps/winapps.conf.
--------------------------------------------------------------------------------
Exiting with status '15'.
```

Update: I managed to run explorer! It was a bit funky as it's using xfreerdp instead of wlfreerdp, but it worked better than wlfreerdp on Niri, since it's a bit of a particular WM. My steps were simple:
- Wrap all calls to winapps tools that may call xfreerdp with `env DISPLAY=:[xwayland-satellite display number] [winapp-command]` so that it works on Niri "well enough", YMMV
- Use the name of the app with the `winapps` command in all lowercase as well as without the `.exe` extension, at least that's how it worked for me with Windows Explorer
- Use the `/size:100%wh` RDP flag in your winapps config in order to actually make the window start at the maximum height Niri allows. Width in niri is dictated by your Niri config, so keep that in mind.

I've yet to figure out how to run a detected app through a launcher (like fuzzel) without the terminal, since I have to include the `DISPLAY` environment variable for legacy reasons.
