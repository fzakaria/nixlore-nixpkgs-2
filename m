From: "rendeko" <rendeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Hydrus Network
Date: Sun, 30 Aug 2020 05:11:15 +0000
Message-ID: <96572.c683377299@nixpkgs.nixlore.dev>
In-Reply-To: <96572@nixpkgs.nixlore.dev>
References: <96572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96572#issuecomment-683377299
X-GitHub-Login: rendeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference sake: I am 100% not a packaging person.
```
with import <nixpkgs> {};

mkShell {
	name = "hydrus";
	
	buildInputs = with python37Packages; [
		python3
		venvShellHook
		glib
		zlib
		libkrb5
		libGL
	];
	
	# environmental variables
    QT_DEBUG_PLUGINS = 1;
	
	venvDir = "venv37";
	
	nativeBuildInputs = [ qt5.wrapQtAppsHook ];
	
	postShellHook = ''	
		export LD_LIBRARY_PATH=${lib.makeLibraryPath [ glib stdenv.cc.cc.lib libkrb5 gcc libGL ]}
		
		touch somefile
        chmod +x somefile
        makeQtWrapper somefile sourceme
        sed -i -e '/exec/d' sourceme
        source sourceme
		
		unset SOURCE_DATE_EPOCH # allow pip to install wheels
		pip3 install --upgrade pip setuptools wheel
		pip3 install beautifulsoup4
		pip3 install chardet
		pip3 install cloudscraper
		pip3 install html5lib
		pip3 install lxml
		pip3 install lz4
		pip3 install nose
		pip3 install numpy
		pip3 install opencv-python-headless
		pip3 install Pillow
		pip3 install psutil
		pip3 install pylzma
		pip3 install pyOpenSSL
		pip3 install PySide2
		pip3 install shiboken2
		pip3 install PyQt5
		pip3 install PySocks
		pip3 install python-mpv
		pip3 install PyYAML
		pip3 install QtPy
		pip3 install requests
		pip3 install Send2Trash
		pip3 install service-identity
		pip3 install six
		pip3 install Twisted
	'';

}
```
