From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compression support missing from GDAL GeoTIFF driver
Date: Thu, 06 Jul 2023 13:35:39 +0000
Message-ID: <238882.c1623695529@nixpkgs.nixlore.dev>
In-Reply-To: <238882@nixpkgs.nixlore.dev>
References: <238882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238882#issuecomment-1623695529
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 ,

I just checked GDAL build messages, and it looks like GDAL is correctly built with LERC.

If I try `mrf` driver, I can see LERC in the list of available compressions:
```
import osgeo.gdal; osgeo.gdal.GetDriverByName("mrf").GetMetadata()['DMD_CREATIONOPTIONLIST']


"<CreationOptionList>   <Option name='COMPRESS' type='string-select' default='PNG' description='PPNG = Palette PNG; DEFLATE = zlib '>       <Value>JPEG</Value>       <Value>PNG</Value>       <Value>PPNG</Value>       <Value>JPNG</Value>       <Value>TIF</Value>       <Value>DEFLATE</Value>       <Value>NONE</Value>       <Value>LERC</Value>       <Value>ZSTD</Value>   </Option>   <Option name='INTERLEAVE' type='string-select' default='PIXEL'>       <Value>PIXEL</Value>       <Value>BAND</Value>   </Option>\n   <Option name='ZSIZE' type='int' description='Third dimension size' default='1'/>   <Option name='QUALITY' type='int' description='Compression dependent control value, for JPEG best=99, bad=0, default=85'/>\n   <Option name='BLOCKSIZE' type='int' description='Block size, both x and y, default 512'/>\n   <Option name='BLOCKXSIZE' type='int' description='Block x size, default=512'/>\n   <Option name='BLOCKYSIZE' type='int' description='Block y size, default=512'/>\n   <Option name='NETBYTEORDER' type='boolean' description='Force endian for certain compress options, default is host order'/>\n   <Option name='CACHEDSOURCE' type='string' description='The source raster, if this is a cache'/>\n   <Option name='UNIFORM_SCALE' type='int' description='Scale of overlays in MRF, usually 2'/>\n   <Option name='NOCOPY' type='boolean' description='Leave created MRF empty, default=no'/>\n   <Option name='DATANAME' type='string' description='Data file name'/>\n   <Option name='INDEXNAME' type='string' description='Index file name'/>\n   <Option name='SPACING' type='int' description='Leave this many unused bytes before each tile, default=0'/>\n   <Option name='PHOTOMETRIC' type='string-select' default='DEFAULT' description='Band interpretation, may affect block encoding'>\n       <Value>MULTISPECTRAL</Value>       <Value>RGB</Value>       <Value>YCC</Value>   </Option>\n   <Option name='OPTIONS' type='string' description='\n     Compression dependent parameters, space separated:\n       ZSTD - boolean, enable libzstd as final stage, preferred over DEFLATE\n       DEFLATE - boolean, enable zlib as final stage\n       GZ - boolean, for DEFLATE enable gzip headers instead of zlib ones when using zlib\n       RAWZ - boolean, for DEFLATE disable all zlib headers\n       Z_STRATEGY - Z_HUFFMAN_ONLY | Z_FILTERED | Z_RLE | Z_FIXED: restricts DEFLATE and PNG strategy\n       LERC_PREC - numeric, set LERC precision, defaults to 0.5 for int and 0.001 for float\n       V1 - boolean, use LERC V1 (older) format\n       L2_VER - numeric, encode specific version of Lerc, default is library default\n                except for single band or INTERLEAVE=BAND, when it defaults to 2\n       OPTIMIZE - boolean, for JPEG, enables Huffman table optimization\n       JFIF - boolean, for JPEG, disable brunsli encoding\n'/></CreationOptionList>\n"
```
