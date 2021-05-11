From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Tue, 11 May 2021 15:28:17 +0000
Message-ID: <103746.c838681937@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-838681937
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant logs:
```
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: starting conversation gdm-autologin for session (0x2030000)
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSessionWorkerJob: Starting worker...
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-autologin] /nix/store/hfkas3kbxmhrly34fq293x8yksdg6dar-gdm-40.0/libexec/gdm-session-worker
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 820
May 11 17:04:07 nixos gdm[804]: accountsservice: ActUserManager: finished handling request for user 'daniel'
May 11 17:04:07 nixos gdm[804]: accountsservice: ActUserManager: unrefing manager owned by fetch user request
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: Enabling debugging
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: connecting to address: unix:abstract=/tmp/dbus-V2mrQeIL
May 11 17:04:07 nixos gdm[804]: GdmDBusServer: new connection 0x1ff5680
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: Handling new connection from worker
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: Authenticating new connection
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: Seat still actively loading, so not setting loaded property
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: Failed to identify the current session: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ConsoleKit was not provided by any .service files
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: seat unloaded, so trying to set loaded property
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: Seat wouldn't load, so giving up on it and setting loaded property
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: worker connection is 0x1ff5680
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: Emitting conversation-started signal
May 11 17:04:07 nixos gdm[804]: Gdm: GdmManager: session conversation started for service gdm-autologin on session
May 11 17:04:07 nixos gdm[804]: Gdm: GdmDisplay: Got automatic login details for display: 1 daniel
May 11 17:04:07 nixos gdm[804]: Gdm: GdmManager: begin auto login for user 'daniel'
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: checking if file 'gnome.desktop' is wayland session: yes
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: setting session to type 'wayland'
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: Set up service gdm-autologin for username daniel on session (0x2030000)
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: selecting user 'daniel' for session '(null)' (0x2030000)
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: Beginning initialization
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: checking if file 'gnome.desktop' is wayland session: yes
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: Conversation started
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: trying to track new user with username daniel
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: finding user 'daniel' state 1
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: finding user 'daniel' state 2
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: Looking for user 'daniel' in accounts service
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: Found object path of user 'daniel': /org/freedesktop/Accounts/User1000
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: finding user 'daniel' state 3
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: user 'daniel' fetched
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: user daniel is now loaded
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: user daniel was not yet known, adding it
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: tracking user 'daniel'
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: not yet loaded, so not emitting user-added signal
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: no pending users, trying to set loaded property
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: already loaded, so not setting loaded property
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionSettings: saved session is
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Saved session is
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionSettings: saved language is
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Saved language is
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: queuing setup for user: daniel (null)
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: finished handling request for user 'daniel'
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: unrefing manager owned by fetch user request
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-autologin username=daniel seat=seat0
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: getting session command for file '.desktop'
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: File '.desktop' not found: Valid key file could not be found in search dirs
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: not using invalid .dmrc session:
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: checking if file 'gnome.desktop' is wayland session: yes
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: authenticating user daniel
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: state AUTHENTICATED
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: trying to get updated username
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: username is 'daniel'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: old-username='daniel' new-username='daniel'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: state AUTHORIZED
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS= -config /nix/store/7wx12hxk7v6p8dhdk3dx924y3gam8a4n-xserver.conf -xkbdir /nix/store/577xacg3cbzzg5gn6s2ccxxr0azd2fyz-xkeyboard-config-2.31/etc/X11/xkb -logfile /dev/null -nolisten tcp
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/7wx12hxk7v6p8dhdk3dx924y3gam8a4n-xserver.conf -xkbdir /nix/store/577xacg3cbzzg5gn6s2ccxxr0azd2fyz-xkeyboard-config-2.31/etc/X11/xkb -logfile /dev/null -nolisten tcp'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=daniel'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=daniel'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=daniel'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/home/daniel'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/home/daniel'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/bash'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/hfkas3kbxmhrly34fq293x8yksdg6dar-gdm-40.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: state ACCREDITED
May 11 17:04:07 nixos gdm[804]: Gdm: GdmSession: type wayland, program? no, seat seat0
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: session display mode set to new-vt
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=wayland'
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: saving account details for user daniel
May 11 17:04:07 nixos gdm[804]: accountsservice: ActUserManager: sending user-changed signal for user daniel
May 11 17:04:07 nixos gdm[804]: accountsservice: ActUserManager: sent user-changed signal for user daniel
May 11 17:04:07 nixos gdm[804]: accountsservice: ActUserManager: updating user daniel
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: sending user-changed signal for user daniel
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: sent user-changed signal for user daniel
May 11 17:04:07 nixos gdm-autologin][820]: accountsservice: ActUserManager: updating user daniel
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=1'
May 11 17:04:07 nixos gdm-autologin][820]: pam_unix(gdm-autologin:session): session opened for user daniel(uid=1000) by (uid=0)
```

The entire log here: https://pastebin.com/276jRc6f (expires in 1 year)
