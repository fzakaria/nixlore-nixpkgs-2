From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Bad file descriptor" and "Too many open files"
Date: Fri, 18 Mar 2022 17:35:12 +0000
Message-ID: <101459.c1072638255@nixpkgs.nixlore.dev>
In-Reply-To: <101459@nixpkgs.nixlore.dev>
References: <101459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101459#issuecomment-1072638255
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes on a possible workaround on macOS, based on some of the other comments/issues linked above:

(based on <https://discussions.apple.com/thread/253001317?answerId=255632520022#255632520022>)

1. Create a file at `/Library/LaunchDaemons/limit.maxfiles.plist`
```
<?xml version="1.0" encoding="UTF-8"?>  
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"  
        "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">  
  <dict>
    <key>Label</key>
    <string>limit.maxfiles</string>
    <key>ProgramArguments</key>
    <array>
      <string>launchctl</string>
      <string>limit</string>
      <string>maxfiles</string>
      <string>64000</string>
      <string>524288</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>ServiceIPC</key>
    <false/>
  </dict>
</plist>
```
2. Make sure the file is owned by `root:wheel`.

3. Activate the config change by running
```bash
sudo launchctl load -w /Library/LaunchDaemons/limit.maxfiles.plist
```
4. (If you like), test the change by running
```bash
launchctl limit maxfiles
```
5. Finally, due to a race condition at startup, you’ll need to restart `nix-daemon` manually after every reboot (or until someone improves this outline to fix the race) by running something like:
```bash
sudo launchctl kickstart -k system/org.nixos.nix-daemon
```
