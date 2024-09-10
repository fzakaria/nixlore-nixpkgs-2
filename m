From: "jon-zuka" <jon-zuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphic Tablet VEIKK Linux Driver
Date: Tue, 10 Sep 2024 09:13:35 +0000
Message-ID: <90581.c2340110966@nixpkgs.nixlore.dev>
In-Reply-To: <90581@nixpkgs.nixlore.dev>
References: <90581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90581#issuecomment-2340110966
X-GitHub-Login: jon-zuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora
```nix
    mkdir -p $out/opt/vktablet/conf/usr
    cp $src/A30.xml $out/opt/vktablet/conf/usr/A30.xml

    cat <<'EOF' > $out/opt/vktablet/conf/comm.xml
    <?xml version="1.0" encoding="utf-8"?>
    <Configure>
      <ShowHotkeyMessage>false</ShowHotkeyMessage>
      <ShowComponentLayout>true</ShowComponentLayout>
      <DisablePenTilt>false</DisablePenTilt>
    </Configure>
    EOF
```
I added the above to my derivation, where A30.xml has the following content:
```xml
<?xml version="1.0" encoding="utf-8"?>
<Configure>
    <Pen model="p01">
        <Button id="1">
            <Action type="mouse">2</Action>
        </Button>
        <Button id="2">
            <Action type="mouse">3</Action>
        </Button>
        <Curve param="0.000,0.500,0.500,1.000"/>
        <WorkMode step="5" device="pen"/>
    </Pen>
    <Tablet vid="0x2feb" enable="pkey,touch" model="A30" pid="0x0002">
        <Key id="1" virtual="false">
            <Action type="key">Ctrl+-</Action>
        </Key>
        <Key id="2" virtual="false">
            <Action type="key">Ctrl+F10</Action>
        </Key>
        <Key id="3" virtual="false">
            <Action type="key">PgUp</Action>
        </Key>
        <Key id="4" virtual="false">
            <Action type="key">PgDn</Action>
        </Key>
        <Touch id="1" event="1">
            <Action type="key">Ctrl+-;</Action>
        </Touch>
        <Touch id="1" event="2">
            <Action type="key">Ctrl++</Action>
        </Touch>
        <Touch id="1" event="3">
            <Action type="key">Ctrl+Win+Right</Action>
        </Touch>
        <Touch id="1" event="4">
            <Action type="key">Ctrl+Win+Left</Action>
        </Touch>
    </Tablet>
    <Mapping>
        <Screen rect="0,0,1920,1080" id="0"/>
        <Work rotation="0" rect="0,0,100,100"/>
    </Mapping>
</Configure>
```
