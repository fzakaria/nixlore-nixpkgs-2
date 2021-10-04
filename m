From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: 3.23 -> 3.23.1
Date: Mon, 04 Oct 2021 12:21:53 +0000
Message-ID: <139794.c933430567@nixpkgs.nixlore.dev>
In-Reply-To: <139794@nixpkgs.nixlore.dev>
References: <139794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139794#issuecomment-933430567
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `libsForQt5.marble`:

```
[ 69%] Building CXX object src/plugins/render/satellites/CMakeFiles/SatellitesPlugin.dir/SatellitesConfigAbstractItem.cpp.o
[ 69%] Building CXX object src/plugins/positionprovider/gpsd/CMakeFiles/GpsdPositionProviderPlugin.dir/GpsdPositionProviderPlugin.cpp.o
[ 69%] Building CXX object src/plugins/render/aprs/CMakeFiles/AprsPlugin.dir/GeoAprsCoordinates.cpp.o
[ 69%] Building CXX object src/plugins/render/satellites/CMakeFiles/SatellitesPlugin.dir/SatellitesConfigNodeItem.cpp.o
/build/marble-21.08.1/src/plugins/positionprovider/gpsd/GpsdPositionProviderPlugin.cpp: In member function 'void Marble::GpsdPositionProviderPlugin::update(gps_data_t)':
/build/marble-21.08.1/src/plugins/positionprovider/gpsd/GpsdPositionProviderPlugin.cpp:83:29: error: 'STATUS_NO_FIX' was not declared in this scope; did you mean 'STATUS_PPS_FIX'?
   83 |     if ( data.fix.status == STATUS_NO_FIX || std::isnan( data.fix.longitude ) || std::isnan( data.fix.latitude ) )
      |                             ^~~~~~~~~~~~~
      |                             STATUS_PPS_FIX
make[2]: *** [src/plugins/positionprovider/gpsd/CMakeFiles/GpsdPositionProviderPlugin.dir/build.make:104: src/plugins/positionprovider/gpsd/CMakeFiles/GpsdPositionProviderPlugin.dir/GpsdPositionProviderPlugin.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:5623: src/plugins/positionprovider/gpsd/CMakeFiles/GpsdPositionProviderPlugin.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

Maybe we should roll this back for now and report the issue upstream. What do you think @hjones2199? CC @ttuegel (for kde applications).
