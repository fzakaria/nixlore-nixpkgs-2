From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.*-nbclassic: fix build failure
Date: Sun, 07 Aug 2022 20:51:57 +0000
Message-ID: <185594.c1207483388@nixpkgs.nixlore.dev>
In-Reply-To: <185594@nixpkgs.nixlore.dev>
References: <185594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185594#issuecomment-1207483388
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, `setupbase.py` (`class Bower(Command)`) would need to be patched, or at least the to-be-created directories copied around, to prevent the bower+npm invocations. the codepath is probably invoked via `css_js_prerelease`, defined in `setupbase.py`

package.json:
```json
{
  "name": "jupyter-nbclassic-deps",
  "private": true,
  "version": "4.0.0",
  "description": "Jupyter NbClassic nodejs dependencies",
  "author": "Jupyter Developers",
  "license": "BSD-3-Clause",
  "repository": {
    "type": "git",
    "url": "https://github.com/jupyter/nbclassic.git"
  },
  "scripts": {
    "bower": "bower install",
    "build": "python setup.py js css",
    "build:webpack": "webpack --mode production",
    "build:watch": "npm run watch",
    "watch": "onchange 'nbclassic/static/**/!(*.min).js' 'nbclassic/static/**/*.less' 'bower.json' -- npm run build"
  },
  "devDependencies": {
    "@babel/core": "^7.15.0",
    "@babel/preset-env": "^7.15.0",
    "@jupyterlab/apputils": "^3.1.3",
    "babel-loader": "^8.2.2",
    "babel-polyfill": "^6.26.0",
    "bower": "^1.8.8",
    "less": "~2",
    "onchange": "^6.0.0",
    "po2json": "^0.4.5",
    "requirejs": "^2.3.6",
    "webpack": "^5.46.0",
    "webpack-cli": "^4.7.2"
  }
}
```

`bower.json`:
```json
{
  "name": "jupyter-notebook-deps",
  "version": "0.0.1",
  "dependencies": {
    "backbone": "components/backbone#~1.2",
    "bootstrap": "bootstrap#~3.4",
    "bootstrap-tour": "0.9.0",
    "codemirror": "components/codemirror#5.56.0+components1",
    "create-react-class": "https://cdn.jsdelivr.net/npm/create-react-class@15.6.3/create-react-class.min.js",
    "es6-promise": "~1.0",
    "font-awesome": "components/font-awesome#~4.7.0",
    "google-caja": "5669",
    "jed": "~1.1.1",
    "jquery": "components/jquery#~3.5.0",
    "jquery-typeahead": "~2.10.6",
    "jquery-ui": "components/jqueryui#~1.12",
    "marked": "~0.7",
    "MathJax": "^2.7.4",
    "moment": "~2.19.3",
    "react": "~16.0.0",
    "requirejs": "~2.2",
    "requirejs-text": "~2.0.15",
    "requirejs-plugins": "~1.0.3",
    "text-encoding": "~0.1",
    "underscore": "components/underscore#~1.8.3",
    "xterm.js": "https://unpkg.com/xterm@~3.1.0/dist/xterm.js",
    "xterm.js-css": "https://unpkg.com/xterm@~3.1.0/dist/xterm.css",
    "xterm.js-fit": "https://unpkg.com/xterm@~3.1.0/dist/addons/fit/fit.js"
  }
}
```
