From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: 14.0.2 -> 15.0.1
Date: Fri, 25 Dec 2020 21:17:51 +0000
Message-ID: <107547.c751291654@nixpkgs.nixlore.dev>
In-Reply-To: <107547@nixpkgs.nixlore.dev>
References: <107547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107547#issuecomment-751291654
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried `arduino` and it works okay for me locally:

```
$ git rev-parse HEAD
d9d16e27c8ed6780c8486094ef95e8c0a38fe3ec

$ ls -l arduino-jdk1*
lrwxrwxrwx 1 matt users 58 Dec 25 15:44 arduino-jdk14 -> /nix/store/4hk2g10wxvw641gyvzp2l4pw304s18z8-arduino-1.8.12
lrwxrwxrwx 1 matt users 58 Dec 25 16:11 arduino-jdk15 -> /nix/store/8ajpqj2yaypg7khs3fa08rxlf4pmyckn-arduino-1.8.12
```

I get past the splash screen and was able to load and compile an example in both of those builds.  Here's the output from the one using jdk 15:

```
$ ./arduino-jdk15/bin/arduino 
Picked up JAVA_TOOL_OPTIONS: 
Set log4j store directory /home/matt/.arduino15

(java:5114): Gtk-WARNING **: 16:16:52.623: Theme parsing error: colors.css:71:44: Invalid number for color value

(java:5114): Gtk-WARNING **: 16:16:52.623: Theme parsing error: colors.css:72:44: Invalid number for color value

(java:5114): Gtk-WARNING **: 16:16:52.623: Theme parsing error: colors.css:74:53: Invalid number for color value

(java:5114): Gtk-WARNING **: 16:16:52.623: Theme parsing error: colors.css:75:53: Invalid number for color value

(java:5114): Gtk-WARNING **: 16:16:52.623: Theme parsing error: colors.css:76:56: Invalid number for color value

(java:5114): Gtk-WARNING **: 16:16:52.623: Theme parsing error: colors.css:77:65: Invalid number for color value
WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by processing.app.linux.GTKLookAndFeelFixer (file:/nix/store/8ajpqj2yaypg7khs3fa08rxlf4pmyckn-arduino-1.8.12/share/arduino/lib/arduino-core.jar) to field com.sun.java.swing.plaf.gtk.GTKLookAndFeel.styleFactory
WARNING: Please consider reporting this to the maintainers of processing.app.linux.GTKLookAndFeelFixer
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release

Sketch uses 1860 bytes (5%) of program storage space. Maximum is 32256 bytes.
Global variables use 188 bytes (9%) of dynamic memory, leaving 1860 bytes for local variables. Maximum is 2048 bytes.
```

@petabyteboy said "I'm taking care of the GC flags in jitsi videobridge", so I'll wait for that but I'm sure I can figure it out myself if needed.  :)
