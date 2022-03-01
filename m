From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Tue, 01 Mar 2022 22:26:04 +0000
Message-ID: <161003.c1055920649@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1055920649
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume the information is coming from the .desktop file? I thought only MIME types could be associated in a .desktop file, so all we need to do is figure out the UTI that correspond to those MIME types?

The .desktop file provides only the mime type. The rest of the information for identifying the file (extension, magic number) comes from the freedesktop.org mime type database. Unless there’s a standard UTI, apps are responsible for defining that information themselves. However, I don’t think we have to mess with UTIs. One can specify the mime type and extension in the `CFBundleDocumentTypes` array, and the app will be associated with the file. This is what `audio/x-opus+ogg` might look like:

    <key>CFBundleDocumentTypes</key>
    <array>
        <dict>
            <key>CFBundleTypeIconSystemGenerated</key>
            <integer>1</integer>
            <key>CFBundleTypeName</key>
            <string>Opus Audio</string>
            <key>CFBundleTypeExtensions</key>
            <array>
                <string>opus</string>
            </array>
            <key>CFBundleTypeMIMETypes</key>
            <array>
                <string>audio/x-opus+ogg</string>
            </array>
            <key>CFBundleTypeRole</key>
            <string>Viewer</string>
            <key>LSHandlerRank</key>
            <string>Default</string>
        </dict>
    </array>
