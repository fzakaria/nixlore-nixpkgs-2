From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk3: restore x11 support on darwin
Date: Mon, 01 Nov 2021 15:04:41 +0000
Message-ID: <132239.c956311102@nixpkgs.nixlore.dev>
In-Reply-To: <132239@nixpkgs.nixlore.dev>
References: <132239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132239#issuecomment-956311102
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built this successfully on macOS 10.15.07, attaching a log and clipping some things just in case they end up being breadcrumbs for someone later...

[pr_132239.log](https://github.com/NixOS/nixpkgs/files/7454126/pr_132239.log)

failed `nm` invocation between lines 884-892:
```
INFO: Reading ../gtk/gtkmarshalers.list...
[113/899] Generating symbol file gdk/libgdk-3.0.dylib.p/libgdk-3.0.dylib.symbolson to capture output)
WARNING: ['nm'] does not work. Relinking will always happen on source changes.
error: nm: invalid argument --
Usage: nm [-agnopruUmxjlfAP[s segname sectname] [-] [-t format] [[-arch <arch_flag>] ...] [file ...]

[135/899] Compiling C object gtk/gtk-launch.p/gtk-launch.c.oinuktitut.c.o-translit.c.ot)
../gtk/gtk-launch.c:142:6: warning: Please add support for creating AppInfo from id for your OS [-W#warnings]
    #warning Please add support for creating AppInfo from id for your OS
```
warnings related to missing xmllint after 3411:
```
[698/899] Generating bloatpad resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[704/899] Generating iconbrowser_resources_c with a custom commando.p/lpr_gtkprintbackendlpr.c.o
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[706/899] Generating exampleapp2 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[707/899] Generating iconbrowser_resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[711/899] Generating widgetfactory_resources_h with a custom commandnstore.c.o.oonbrowser_resources.c.o
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[715/899] Generating gtkdemo_resources_h with a custom command.p/iconbrowserwin.c.oo
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[716/899] Generating widgetfactory_resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[721/899] Generating gtkdemo_resources_c with a custom commandy.p/widget-factory.c.odgetfactory_resources.c.o
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[745/899] Compiling C object demos/gtk-demo/gtk3-demo.p/event_axes.c.oc.oemo_resources.c.o
../demos/gtk-demo/event_axes.c:441:58: warning: format specifies type 'unsigned long' but the argument has type 'guint64' (aka 'unsigned long long') [-Wformat]
```
